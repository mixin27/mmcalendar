package dev.mixin27.mmcalendar.watch

import android.content.ComponentName
import android.content.Context
import androidx.wear.tiles.TileService
import androidx.wear.watchface.complications.datasource.ComplicationDataSourceUpdateRequester

/** Asks the system to redraw the Tile and every complication slot using ours. */
object WatchRefresh {
    fun requestAll(context: Context) {
        // The Tile updater binds to a service, which a BroadcastReceiver's
        // own context may not do (MidnightReceiver crashed on app updates
        // and clock changes); the application context may.
        val app = context.applicationContext
        TileService.getUpdater(app).requestUpdate(CalendarTileService::class.java)
        ComplicationDataSourceUpdateRequester
            .create(app, ComponentName(app, MoonComplicationService::class.java))
            .requestUpdateAll()
    }
}
