package dev.mixin27.backup_folder

import android.app.Activity
import android.content.ContentResolver
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.provider.DocumentsContract
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.PluginRegistry
import java.util.concurrent.Executors

/**
 * A folder the person picks once through the Storage Access Framework (on
 * the phone, an SD card, or a cloud drive such as Google Drive), kept with a
 * persistable permission, and the files in it.
 *
 * Registered in every engine, including the Workmanager one: picking needs
 * an Activity, everything else only the app's content resolver, so
 * background backups work. A folder's id is its tree URI; files are found
 * by display name.
 */
class BackupFolderPlugin :
    FlutterPlugin,
    MethodChannel.MethodCallHandler,
    ActivityAware,
    PluginRegistry.ActivityResultListener {
    companion object {
        const val CHANNEL = "dev.mixin27.mmcalendar/backup_folder"
        private const val PICK_FOLDER = 4127
        private const val MIME = "application/octet-stream"
    }

    private lateinit var channel: MethodChannel
    private lateinit var context: Context
    private val io = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())
    private var binding: ActivityPluginBinding? = null
    private var pending: MethodChannel.Result? = null

    private val resolver: ContentResolver get() = context.contentResolver

    override fun onAttachedToEngine(flutter: FlutterPlugin.FlutterPluginBinding) {
        context = flutter.applicationContext
        channel = MethodChannel(flutter.binaryMessenger, CHANNEL)
        channel.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(flutter: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        this.binding = binding
        binding.addActivityResultListener(this)
    }

    override fun onDetachedFromActivity() {
        binding?.removeActivityResultListener(this)
        binding = null
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) =
        onAttachedToActivity(binding)

    override fun onDetachedFromActivityForConfigChanges() = onDetachedFromActivity()

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "pickFolder" -> pickFolder(result)
            "folderName" -> background(result) { folderName(tree(call)) }
            "list" -> background(result) { list(tree(call)) }
            "write" -> background(result) {
                write(tree(call), call.argument<String>("name")!!, call.argument<ByteArray>("bytes")!!)
                null
            }
            "read" -> background(result) { read(tree(call), call.argument<String>("name")!!) }
            "delete" -> background(result) {
                delete(tree(call), call.argument<String>("name")!!)
                null
            }
            else -> result.notImplemented()
        }
    }

    private fun tree(call: MethodCall): Uri = Uri.parse(call.argument<String>("id")!!)

    private fun background(result: MethodChannel.Result, work: () -> Any?) {
        io.execute {
            try {
                val value = work()
                main.post { result.success(value) }
            } catch (e: SecurityException) {
                main.post { result.error("no_access", e.message, null) }
            } catch (e: Exception) {
                main.post { result.error("failed", e.message, null) }
            }
        }
    }

    private fun pickFolder(result: MethodChannel.Result) {
        val activity: Activity = binding?.activity ?: run {
            result.error("no_activity", "A folder can only be picked from the app.", null)
            return
        }
        if (pending != null) {
            result.error("busy", "A folder picker is already open.", null)
            return
        }
        pending = result
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).addFlags(
            Intent.FLAG_GRANT_READ_URI_PERMISSION or
                Intent.FLAG_GRANT_WRITE_URI_PERMISSION or
                Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION,
        )
        activity.startActivityForResult(intent, PICK_FOLDER)
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != PICK_FOLDER) return false
        val result = pending ?: return true
        pending = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(null)
            return true
        }
        background(result) {
            resolver.takePersistableUriPermission(
                uri,
                Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION,
            )
            mapOf("id" to uri.toString(), "name" to folderName(uri))
        }
        return true
    }

    private fun folderDocument(tree: Uri): Uri =
        DocumentsContract.buildDocumentUriUsingTree(tree, DocumentsContract.getTreeDocumentId(tree))

    /** The folder's name, or null when the permission is gone. */
    private fun folderName(tree: Uri): String? {
        val held = resolver.persistedUriPermissions.any { it.uri == tree && it.isWritePermission }
        if (!held) return null
        resolver.query(
            folderDocument(tree),
            arrayOf(DocumentsContract.Document.COLUMN_DISPLAY_NAME),
            null, null, null,
        )?.use { if (it.moveToFirst()) return it.getString(0) }
        return null
    }

    private data class Child(val documentId: String, val name: String, val modified: Long, val size: Long)

    private fun children(tree: Uri): List<Child> {
        val uri = DocumentsContract.buildChildDocumentsUriUsingTree(
            tree,
            DocumentsContract.getTreeDocumentId(tree),
        )
        val out = mutableListOf<Child>()
        resolver.query(
            uri,
            arrayOf(
                DocumentsContract.Document.COLUMN_DOCUMENT_ID,
                DocumentsContract.Document.COLUMN_DISPLAY_NAME,
                DocumentsContract.Document.COLUMN_LAST_MODIFIED,
                DocumentsContract.Document.COLUMN_SIZE,
            ),
            null, null, null,
        )?.use { c ->
            while (c.moveToNext()) {
                out.add(Child(c.getString(0), c.getString(1) ?: "", c.getLong(2), c.getLong(3)))
            }
        } ?: throw SecurityException("The folder can't be read.")
        return out
    }

    private fun child(tree: Uri, name: String): Uri? =
        children(tree).firstOrNull { it.name == name }?.let {
            DocumentsContract.buildDocumentUriUsingTree(tree, it.documentId)
        }

    private fun list(tree: Uri): List<Map<String, Any>> = children(tree).map {
        mapOf("name" to it.name, "modified" to it.modified, "size" to it.size)
    }

    private fun write(tree: Uri, name: String, bytes: ByteArray) {
        val target = child(tree, name)
            ?: DocumentsContract.createDocument(resolver, folderDocument(tree), MIME, name)
            ?: throw IllegalStateException("The file couldn't be created.")
        resolver.openOutputStream(target, "wt")?.use { it.write(bytes) }
            ?: throw IllegalStateException("The file couldn't be written.")
    }

    private fun read(tree: Uri, name: String): ByteArray {
        val target = child(tree, name) ?: throw IllegalStateException("No file named $name.")
        return resolver.openInputStream(target)?.use { it.readBytes() }
            ?: throw IllegalStateException("The file couldn't be read.")
    }

    private fun delete(tree: Uri, name: String) {
        child(tree, name)?.let { DocumentsContract.deleteDocument(resolver, it) }
    }
}
