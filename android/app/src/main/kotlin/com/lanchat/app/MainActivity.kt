package com.lanchat.app

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var multicastPlugin: MulticastLockPlugin? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val multicast = MulticastLockPlugin(applicationContext)
        multicastPlugin = multicast
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.lanchat.app/multicast"
        ).setMethodCallHandler(multicast)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.lanchat.app/foreground"
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "start" -> {
                    val count = call.argument<Int>("peerCount") ?: 0
                    ChatForegroundService.start(applicationContext, count)
                    result.success(true)
                }
                "stop" -> {
                    ChatForegroundService.stop(applicationContext)
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onDestroy() {
        multicastPlugin?.release()
        super.onDestroy()
    }
}
