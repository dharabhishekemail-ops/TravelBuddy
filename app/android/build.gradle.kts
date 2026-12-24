allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
// flutter_pcm_sound 3.3.3 (Lina's live voice) compiles against Android 33, but the AndroidX libraries the build
// pulls in need 34 or later, which the debug build's AAR metadata check enforces (CI failed 24-Dec-2026).  A plugin
// below 34 compiles against the app's level instead; compiling against a newer SDK changes no behaviour (the app's
// targetSdk decides that).  Registered before the block below, while no subproject is evaluated yet.
subprojects {
    afterEvaluate {
        val android = extensions.findByName("android")
        if (android is com.android.build.gradle.LibraryExtension && (android.compileSdk ?: 0) < 34) {
            android.compileSdk = 37
        }
    }
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
