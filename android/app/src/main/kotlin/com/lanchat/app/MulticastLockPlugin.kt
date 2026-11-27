package com.lanchat.app

import android.content.Context
import android.net.wifi.WifiManager
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/**
 * Manages Android WifiManager.MulticastLock so mDNS (_lanchat._tcp) and
 * UDP multicast beacons (239.255.77.1) are not filtered by the Wi-Fi driver.
 */
class MulticastLockPlugin(private val context: Context) : MethodChannel.MethodCallHandler {
    private var multicastLock: WifiManager.MulticastLock? = null

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "acquire" -> {
                result.success(acquire())
            }
            "release" -> {
                release()
                result.success(true)
            }
            "isHeld" -> {
                result.success(multicastLock?.isHeld == true)
            }
            else -> result.notImplemented()
        }
    }

    fun acquire(): Boolean {
        val wifiManager = context.applicationContext
            .getSystemService(Context.WIFI_SERVICE) as? WifiManager ?: return false
        if (multicastLock == null) {
            multicastLock = wifiManager.createMulticastLock("LANChatMulticastLock").apply {
                setReferenceCounted(false)
            }
        }
        if (multicastLock?.isHeld != true) {
            multicastLock?.acquire()
        }
        return multicastLock?.isHeld == true
    }

    fun release() {
        if (multicastLock?.isHeld == true) {
            multicastLock?.release()
        }
    }
}
