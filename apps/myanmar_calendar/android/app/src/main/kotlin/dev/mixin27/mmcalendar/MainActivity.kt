package dev.mixin27.mmcalendar

import android.content.ComponentName
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val APP_ICON_CHANNEL = "dev.mixin27.mmcalendar/app_icon"
    private val launcherAliases = mapOf(
        "default" to "dev.mixin27.mmcalendar.MainActivityDefault",
        "moon" to "dev.mixin27.mmcalendar.MainActivityMoon",
        "forest" to "dev.mixin27.mmcalendar.MainActivityForest",
        "minimal_flat" to "dev.mixin27.mmcalendar.MainActivityMinimalFlat",
        "premium_dark" to "dev.mixin27.mmcalendar.MainActivityPremiumDark",
        "traditional_myanmar" to "dev.mixin27.mmcalendar.MainActivityTraditionalMyanmar",
        "dawn" to "dev.mixin27.mmcalendar.MainActivityDawn",
        "thingyan" to "dev.mixin27.mmcalendar.MainActivityThingyan",
        "pagoda" to "dev.mixin27.mmcalendar.MainActivityPagoda",
        "classic" to "dev.mixin27.mmcalendar.MainActivityClassic",
    )
    private val manifestEnabledAliasDefaults = mapOf(
        "default" to true,
        "moon" to false,
        "forest" to false,
        "minimal_flat" to false,
        "premium_dark" to false,
        "traditional_myanmar" to false,
        "dawn" to false,
        "thingyan" to false,
        "pagoda" to false,
        "classic" to false,
    )

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Recover state if MainActivity was disabled by older builds.
        ensureMainActivityEnabled()
    }

    private var backupFolder: BackupFolderChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        backupFolder = BackupFolderChannel(this, flutterEngine.dartExecutor.binaryMessenger)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            APP_ICON_CHANNEL
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "isSupported" -> result.success(true)
                "getCurrentIcon" -> result.success(getCurrentIconId())
                "setAppIcon" -> {
                    val iconId = call.argument<String>("iconId")
                    if (iconId == null) {
                        result.error(
                            "invalid_argument",
                            "A valid iconId is required.",
                            null,
                        )
                    } else if (!launcherAliases.containsKey(iconId)) {
                        result.error(
                            "invalid_icon",
                            "The requested app icon is not configured.",
                            iconId,
                        )
                    } else if (setLauncherIcon(iconId)) {
                        result.success(true)
                    } else {
                        result.error(
                            "native_change_failed",
                            "Android did not apply the selected app icon.",
                            iconId,
                        )
                    }
                }
                else -> result.notImplemented()
            }
        }
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (backupFolder?.onActivityResult(requestCode, resultCode, data) == true) return
        @Suppress("DEPRECATION")
        super.onActivityResult(requestCode, resultCode, data)
    }

    private fun setLauncherIcon(iconId: String): Boolean {
        return try {
            val packageManager = packageManager
            ensureMainActivityEnabled()
            val targetAlias = launcherAliases.getValue(iconId)

            launcherAliases.forEach { (id, aliasClass) ->
                val componentName = ComponentName(this, aliasClass)
                val shouldEnable = aliasClass == targetAlias
                if (isAliasEnabled(packageManager, componentName, id) != shouldEnable) {
                    packageManager.setComponentEnabledSetting(
                        componentName,
                        if (shouldEnable) {
                            PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                        } else {
                            PackageManager.COMPONENT_ENABLED_STATE_DISABLED
                        },
                        PackageManager.DONT_KILL_APP
                    )
                }
            }

            // Verify the icon switch result using effective alias state.
            getCurrentIconId() == iconId
        } catch (e: Exception) {
            android.util.Log.e("MainActivity", "Failed to switch app icon", e)
            false
        }
    }

    private fun ensureMainActivityEnabled() {
        val packageManager = packageManager
        val mainActivityComponent = ComponentName(this, MainActivity::class.java)
        val currentState = packageManager.getComponentEnabledSetting(mainActivityComponent)
        if (currentState == PackageManager.COMPONENT_ENABLED_STATE_DISABLED ||
            currentState == PackageManager.COMPONENT_ENABLED_STATE_DISABLED_USER ||
            currentState == PackageManager.COMPONENT_ENABLED_STATE_DISABLED_UNTIL_USED
        ) {
            packageManager.setComponentEnabledSetting(
                mainActivityComponent,
                PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
                PackageManager.DONT_KILL_APP
            )
        }
    }

    private fun getCurrentIconId(): String {
        return try {
            val packageManager = packageManager
            launcherAliases.entries.firstOrNull { (id, aliasClass) ->
                isAliasEnabled(packageManager, ComponentName(this, aliasClass), id)
            }?.key ?: "default"
        } catch (_: Exception) {
            "default"
        }
    }

    private fun isAliasEnabled(
        packageManager: PackageManager,
        componentName: ComponentName,
        aliasId: String,
    ): Boolean {
        return when (packageManager.getComponentEnabledSetting(componentName)) {
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED -> true
            PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
            PackageManager.COMPONENT_ENABLED_STATE_DISABLED_USER,
            PackageManager.COMPONENT_ENABLED_STATE_DISABLED_UNTIL_USED -> false
            PackageManager.COMPONENT_ENABLED_STATE_DEFAULT ->
                manifestEnabledAliasDefaults[aliasId] ?: false
            else -> false
        }
    }
}
