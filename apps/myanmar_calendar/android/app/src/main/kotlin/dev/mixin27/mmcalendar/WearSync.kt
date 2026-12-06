package dev.mixin27.mmcalendar

import android.content.Context
import android.util.Log
import com.google.android.gms.wearable.PutDataRequest
import com.google.android.gms.wearable.Wearable
import org.json.JSONObject

/**
 * Sends a Wear OS watch the next 90 days of birthdays and the picked city
 * over the Wearable Data Layer.
 *
 * Dart writes them as JSON to SharedPreferences (`wear_sync`, see
 * WidgetLocalDataSource) whenever the widgets' data is rewritten: when
 * people or the city change, and on the daily refresh. [CalendarApplication]
 * hands each new value to [send]. The watch app (same package and signing,
 * as the Data Layer requires) saves it in `PhoneSyncListenerService`.
 */
object WearSync {
    /** The data item's path; the watch's listener filters on it. */
    const val PATH = "/mmcalendar/phone_sync"

    /** Dart's SharedPreferences key `wear_sync`, with its prefix. */
    const val PREF_KEY = "flutter.wear_sync"

    /**
     * The data item's bytes: [json] as UTF-8, or null when it isn't the
     * object Dart writes (`v` and a `bd` list).
     */
    fun encode(json: String?): ByteArray? {
        if (json == null) return null
        val valid =
            try {
                val o = JSONObject(json)
                o.has("v") && o.optJSONArray("bd") != null
            } catch (e: Exception) {
                false
            }
        return if (valid) json.toByteArray(Charsets.UTF_8) else null
    }

    /**
     * Puts [json] on the Data Layer. The same bytes again change nothing,
     * so the watch only hears of real changes. Without Play services or a
     * paired watch this quietly does nothing.
     */
    fun send(context: Context, json: String?) {
        val bytes = encode(json) ?: return
        try {
            val request = PutDataRequest.create(PATH).setData(bytes).setUrgent()
            Wearable.getDataClient(context.applicationContext)
                .putDataItem(request)
                .addOnFailureListener { Log.d(TAG, "Not sent to the watch: ${it.message}") }
        } catch (e: Exception) {
            Log.d(TAG, "Not sent to the watch: ${e.message}")
        }
    }

    private const val TAG = "WearSync"
}
