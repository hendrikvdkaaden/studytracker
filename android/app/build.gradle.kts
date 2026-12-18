import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing credentials, kept out of the repository. Create
// android/key.properties (it is gitignored) from key.properties.example after
// generating the upload keystore. Without it, a release build falls back to
// the debug key -- fine for `flutter run --release`, rejected by Play.
val keystoreProperties = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) file.inputStream().use { load(it) }
}
val hasReleaseSigning = keystoreProperties.getProperty("storeFile") != null

/// Added to the pubspec build number to form the Play versionCode. See the
/// note at the versionCode assignment for why the two stores cannot share a
/// counter.
val ANDROID_VERSION_CODE_OFFSET = 1000

android {
    namespace = "com.hendrikvdk.deadly"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }

    defaultConfig {
        applicationId = "com.hendrikvdk.deadly"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        // Pinned: device_calendar_plus needs 24, and the Flutter default
        // could shift underneath us.
        minSdk = 24
        targetSdk = flutter.targetSdkVersion
        // Play and the App Store count builds independently, but pubspec.yaml
        // has one build number for both. iOS is already at 10, so an Android
        // upload would collide with numbers that belong to a different store.
        //
        // The offset gives Android its own space while keeping one number to
        // bump in pubspec: Android build N is simply iOS build N plus the
        // offset. Raise ANDROID_VERSION_CODE_OFFSET only if Play ever ends up
        // ahead -- Play permanently rejects a versionCode it has seen before,
        // so this may never go down.
        versionCode = flutter.versionCode + ANDROID_VERSION_CODE_OFFSET
        versionName = flutter.versionName
    }

    signingConfigs {
        if (hasReleaseSigning) {
            create("release") {
                storeFile = rootProject.file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            // Falls back to the debug key when key.properties is absent, so a
            // fresh clone can still run `flutter run --release`. A bundle
            // signed that way is rejected by Play -- the check below makes
            // that loud rather than letting it reach the upload.
            signingConfig = if (hasReleaseSigning) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
        }
    }

    // A debug-signed app bundle is only ever a mistake: it cannot be uploaded,
    // and the failure otherwise surfaces in the Play Console rather than here.
    tasks.whenTaskAdded {
        if (name == "bundleRelease" && !hasReleaseSigning) {
            doFirst {
                throw GradleException(
                    "Cannot build a release bundle: android/key.properties is " +
                        "missing, so the bundle would be signed with the debug " +
                        "key and rejected by Play. See key.properties.example.",
                )
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
