import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    id("kotlin-android")
    id("org.jetbrains.kotlin.plugin.compose")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "dev.mixin27.mmcalendar"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        // Flag to enable support for the new language APIs
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }


    buildFeatures {
        compose = true
    }

    defaultConfig {
        applicationId = "dev.mixin27.mmcalendar"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        multiDexEnabled = true
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = keystoreProperties["storeFile"]?.let { file(it) }
            storePassword = keystoreProperties["storePassword"] as String
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

dependencies {
    // flutter_local_notifications dependency requires desugaring for Android versions below 26
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
    // Home screen widgets (same Glance as the home_widget plugin).
    implementation("androidx.glance:glance-appwidget:1.1.1")
    // Sends birthdays and the city to the Wear OS app (WearSync).
    implementation("com.google.android.gms:play-services-wearable:19.0.0")
    // JVM tests for the widgets' JSON code; Android's own org.json is a stub
    // off the device.
    testImplementation("junit:junit:4.13.2")
    testImplementation("org.json:json:20240303")
    // If enabling desugaring may result in a Flutter apps crashing on Android 12L and above occur error
    // implementation("androidx.window:window:1.0.0")
    // implementation("androidx.window:window-java:1.0.0")
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
