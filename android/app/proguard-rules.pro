# Keep TensorFlow Lite classes
-keep class org.tensorflow.** { *; }
-keep class org.tensorflow.lite.** { *; }
-keep class org.tensorflow.lite.gpu.GpuDelegateFactory$Options { *; }
-keep class org.tensorflow.lite.gpu.GpuDelegateFactory$Options$GpuBackend { *; }

# Keep JNI libraries
-keep class * extends java.lang.Exception
-keep class * extends android.app.Application
-keep class * extends android.app.Activity
-keep class * extends android.app.Service

# Keep all native methods
-keepclasseswithmembers class * {
    native <methods>;
}
