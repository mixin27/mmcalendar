package dev.mixin27.mmcalendar

import android.app.Application
import android.content.Context
import android.content.SharedPreferences

/**
 * Passes what Dart saves for a Wear OS watch on to [WearSync], from the app
 * and from its background widget refresh (both run in this process).
 */
class CalendarApplication : Application() {
    // SharedPreferences holds listeners weakly, so keep this one here.
    private val wearListener =
        SharedPreferences.OnSharedPreferenceChangeListener { preferences, key ->
            if (key == WearSync.PREF_KEY) WearSync.send(this, preferences.getString(key, null))
        }

    override fun onCreate() {
        super.onCreate()
        val preferences = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
        preferences.registerOnSharedPreferenceChangeListener(wearListener)
        // A watch paired since the last change still gets the data.
        WearSync.send(this, preferences.getString(WearSync.PREF_KEY, null))
    }
}
