// plugins {
//     id("com.android.application")
//     id("kotlin-android")
//     // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
//     id("dev.flutter.flutter-gradle-plugin")
// }

// android {
//     namespace = "com.example.curfox_new"
//     compileSdk = flutter.compileSdkVersion
//     ndkVersion = flutter.ndkVersion

//     compileOptions {
//         sourceCompatibility = JavaVersion.VERSION_11
//         targetCompatibility = JavaVersion.VERSION_11
//     }

//     kotlinOptions {
//         jvmTarget = JavaVersion.VERSION_11.toString()
//     }

//     defaultConfig {
//         // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
//         applicationId = "com.example.curfox_new"
//         // You can update the following values to match your application needs.
//         // For more information, see: https://flutter.dev/to/review-gradle-config.
//         minSdk = flutter.minSdkVersion
//         targetSdk = flutter.targetSdkVersion
//         versionCode = flutter.versionCode
//         versionName = flutter.versionName
//     }

//     buildTypes {
//         release {
//             // TODO: Add your own signing config for the release build.
//             // Signing with the debug keys for now, so `flutter run --release` works.
//             signingConfig = signingConfigs.getByName("debug")
//         }
//     }
// }

// flutter {
//     source = "../.."
// }


import java.util.Properties
import java.io.FileInputStream

// Load local.properties
val localProperties = Properties().apply {
    val localPropertiesFile = rootProject.file("local.properties")
    if (localPropertiesFile.exists()) {
        localPropertiesFile.reader(Charsets.UTF_8).use { load(it) }
    }
}

val flutterRoot: String = localProperties.getProperty("flutter.sdk")
    ?: throw GradleException("Flutter SDK not found. Define location with flutter.sdk in the local.properties file.")

val flutterVersionCode: Int = localProperties.getProperty("flutter.versionCode")?.toInt() ?: 1
val flutterVersionName: String = localProperties.getProperty("flutter.versionName") ?: "1.0"

// Load keystore properties
val keystoreProperties = Properties().apply {
    val keystorePropertiesFile = rootProject.file("key.properties")
    if (keystorePropertiesFile.exists()) {
        load(FileInputStream(keystorePropertiesFile))
    }
}

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

// apply(from = "$flutterRoot/packages/flutter_tools/gradle/flutter.gradle")

android {
    namespace = "com.curfox.curfox"
    compileSdk = 33

    sourceSets["main"].java.srcDirs("src/main/kotlin")

    defaultConfig {
        applicationId = "com.curfox.curfox"
        minSdk = 21
        targetSdk = 33
        multiDexEnabled = true
    }

    flavorDimensions += "app"

    productFlavors {
        create("mngLocal") {
            dimension = "app"
            applicationId = "com.curfox.mng.local"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("parallaxdev") {
            dimension = "app"
            applicationId = "com.curfox.parallax.dev"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("demodev") {
            dimension = "app"
            applicationId = "com.curfox.demo.dev"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("mngDev") {
            dimension = "app"
            applicationId = "com.curfox.mng.dev"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("royalDev") {
            dimension = "app"
            applicationId = "com.curfox.royalexpress.dev"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("parallax") {
            dimension = "app"
            applicationId = "com.curfox.parallax"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("demo") {
            dimension = "app"
            applicationId = "com.curfox.demo"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("mngdelivery") {
            dimension = "app"
            applicationId = "com.curfox.mngdelivery"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
            // resValue("string", "flutter_target", "lib/flavours/main_mngdelivery.dart")
        }
        create("jhatta") {
            dimension = "app"
            applicationId = "com.curfox.jhattadriver"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("vegaya") {
            dimension = "app"
            applicationId = "com.curfox.vegaya"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("redboxtrial") {
            dimension = "app"
            applicationId = "com.curfox.redboxtrial"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("zeebo") {
            dimension = "app"
            applicationId = "com.curfox.zeebo"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("dianasia") {
            dimension = "app"
            applicationId = "com.curfox.dianasia"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("redmail") {
            dimension = "app"
            applicationId = "com.curfox.redmail"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("danfe") {
            dimension = "app"
            applicationId = "com.curfox.danfe"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("emoverservice") {
            dimension = "app"
            applicationId = "com.curfox.emoverservice"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("azoozexpress") {
            dimension = "app"
            applicationId = "com.curfox.azoozexpress"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("llkexpresstrial") {
            dimension = "app"
            applicationId = "com.curfox.llkexpresstrial"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("smartexpress") {
            dimension = "app"
            applicationId = "com.curfox.smartexpress"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("klexpress") {
            dimension = "app"
            applicationId = "com.curfox.klexpress"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("rapidexpress") {
            dimension = "app"
            applicationId = "com.curfox.rapidexpress"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("royalexpress") {
            dimension = "app"
            applicationId = "com.curfox.royalexpress"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
        create("cargowise") {
            dimension = "app"
            applicationId = "com.curfox.cargowise"
            versionCode = flutterVersionCode
            versionName = flutterVersionName
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = true
            isShrinkResources = true
        }
    }

    lint {
        checkReleaseBuilds = false
    }
}

// flutter {
//     source = "../.."
// }

dependencies {
    // implementation("org.jetbrains.kotlin:kotlin-stdlib-jdk7:${extra["kotlin_version"]}")
    implementation("org.jetbrains.kotlin:kotlin-stdlib")

    implementation("androidx.multidex:multidex:2.0.1")
}
