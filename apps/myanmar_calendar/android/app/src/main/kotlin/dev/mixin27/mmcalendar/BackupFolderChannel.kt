package dev.mixin27.mmcalendar

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.provider.DocumentsContract
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executors

/**
 * Settings › Backup › Back up automatically: a folder the person picks once
 * through the Storage Access Framework (on the phone, an SD card, or a
 * cloud drive such as Google Drive), kept with a persistable permission,
 * and the backup files in it.
 *
 * A folder's id is its tree URI. Files are found by display name.
 */
class BackupFolderChannel(
    private val activity: Activity,
    messenger: BinaryMessenger,
) {
    companion object {
        const val NAME = "dev.mixin27.mmcalendar/backup_folder"
        private const val PICK_FOLDER = 4127
        private const val MIME = "application/octet-stream"
    }

    private val channel = MethodChannel(messenger, NAME)
    private val io = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())
    private var pending: MethodChannel.Result? = null

    init {
        channel.setMethodCallHandler(::handle)
    }

    private fun handle(call: MethodCall, result: MethodChannel.Result) {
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

    /** From MainActivity.onActivityResult; true when it was ours. */
    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != PICK_FOLDER) return false
        val result = pending ?: return true
        pending = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(null)
            return true
        }
        background(result) {
            activity.contentResolver.takePersistableUriPermission(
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
        val held = activity.contentResolver.persistedUriPermissions.any {
            it.uri == tree && it.isWritePermission
        }
        if (!held) return null
        activity.contentResolver.query(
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
        activity.contentResolver.query(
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
            ?: DocumentsContract.createDocument(activity.contentResolver, folderDocument(tree), MIME, name)
            ?: throw IllegalStateException("The file couldn't be created.")
        activity.contentResolver.openOutputStream(target, "wt")?.use { it.write(bytes) }
            ?: throw IllegalStateException("The file couldn't be written.")
    }

    private fun read(tree: Uri, name: String): ByteArray {
        val target = child(tree, name) ?: throw IllegalStateException("No file named $name.")
        return activity.contentResolver.openInputStream(target)?.use { it.readBytes() }
            ?: throw IllegalStateException("The file couldn't be read.")
    }

    private fun delete(tree: Uri, name: String) {
        child(tree, name)?.let { DocumentsContract.deleteDocument(activity.contentResolver, it) }
    }
}
