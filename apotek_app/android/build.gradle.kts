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

    plugins.withId("com.android.library") {
        extensions.configure<com.android.build.api.variant.LibraryAndroidComponentsExtension> {
            finalizeDsl { dsl ->
                dsl.compileSdk = 36
                dsl.compileSdkMinor = 1
                dsl.buildToolsVersion = "36.1.0"
                dsl.ndkVersion = "30.0.14904198"
            }
        }
    }
    plugins.withId("com.android.application") {
        extensions.configure<com.android.build.api.variant.ApplicationAndroidComponentsExtension> {
            finalizeDsl { dsl ->
                dsl.compileSdk = 36
                dsl.compileSdkMinor = 1
                dsl.buildToolsVersion = "36.1.0"
                dsl.ndkVersion = "30.0.14904198"
            }
        }
    }
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
