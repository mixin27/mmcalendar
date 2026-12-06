package dev.mixin27.mmcalendar.watch

import android.content.Context
import android.net.Uri
import android.util.Log
import androidx.work.ExistingWorkPolicy
import androidx.work.OneTimeWorkRequest
import androidx.work.WorkManager
import androidx.work.workDataOf
import com.google.android.gms.wearable.DataEvent
import com.google.android.gms.wearable.DataEventBuffer
import com.google.android.gms.wearable.Wearable
import com.google.android.gms.wearable.WearableListenerService
import dev.fluttercommunity.workmanager.BackgroundWorker
import org.json.JSONObject

/**
 * What the phone app sends over the Wearable Data Layer (its `WearSync`):
 * the next 90 days of birthdays and the picked city, as JSON
 * (`v`, `city`, `bd`).
 *
 * It is saved for Dart as `phone_sync` in SharedPreferences, where
 * WatchPayloadWriter merges it into the slim payload, and the payload is
 * rebuilt at once by the daily Workmanager task's Dart code.
 */
object PhoneSync {
    /** The phone's data item path. */
    const val PATH = "/mmcalendar/phone_sync"

    /** Dart's SharedPreferences key `phone_sync`, with its prefix. */
    const val PREF_KEY = "flutter.phone_sync"

    /** The JSON in [bytes], or null unless it is what the phone writes. */
    fun decode(bytes: ByteArray?): String? {
        if (bytes == null) return null
        val json = String(bytes, Charsets.UTF_8)
        return try {
            val o = JSONObject(json)
            if (o.has("v") && o.optJSONArray("bd") != null) json else null
        } catch (e: Exception) {
            null
        }
    }

    /** Saves [json] and rebuilds the payload, unless nothing changed. */
    fun save(context: Context, json: String) {
        val preferences = WatchPayload.preferences(context)
        if (preferences.getString(PREF_KEY, null) == json) return
        preferences.edit().putString(PREF_KEY, json).apply()
        rebuild(context)
    }

    /** The phone's latest item, for a watch app installed after it was sent. */
    fun fetch(context: Context) {
        try {
            Wearable.getDataClient(context)
                .getDataItems(Uri.Builder().scheme("wear").path(PATH).build())
                .addOnSuccessListener { items ->
                    val json = items.firstOrNull()?.let { decode(it.data) }
                    items.release()
                    if (json != null) save(context, json)
                }
        } catch (e: Exception) {
            Log.d(TAG, "Phone data not read: ${e.message}")
        }
    }

    /**
     * Runs the Dart side of the daily task (WatchPayloadScheduler) once now:
     * it rewrites the payload with the phone's data, and the Tile and
     * complications redraw when it changes.
     */
    private fun rebuild(context: Context) {
        val request =
            OneTimeWorkRequest.Builder(BackgroundWorker::class.java)
                .setInputData(workDataOf(BackgroundWorker.DART_TASK_KEY to TASK))
                .build()
        WorkManager.getInstance(context).enqueueUniqueWork(TASK, ExistingWorkPolicy.REPLACE, request)
    }

    private const val TASK = "watchPayloadPhoneSync"
    private const val TAG = "PhoneSync"
}

/** Hears the phone's data item change, even when the app isn't running. */
class PhoneSyncListenerService : WearableListenerService() {
    override fun onDataChanged(events: DataEventBuffer) {
        for (event in events) {
            if (event.type != DataEvent.TYPE_CHANGED) continue
            val item = event.dataItem
            if (item.uri.path != PhoneSync.PATH) continue
            PhoneSync.decode(item.data)?.let { PhoneSync.save(this, it) }
        }
        events.release()
    }
}
