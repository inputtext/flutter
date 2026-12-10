package com.example.pixelpulse

import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager
import android.net.Uri
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val prefs = getSharedPreferences("pixelpulse", MODE_PRIVATE)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "pixelpulse/device").setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "battery" -> {
                        val state = registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
                        val level = state?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: -1
                        val scale = state?.getIntExtra(BatteryManager.EXTRA_SCALE, 100) ?: 100
                        val plugged = state?.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0) ?: 0
                        result.success(mapOf("level" to (if (level >= 0 && scale > 0) level * 100 / scale else -1), "charging" to (plugged != 0)))
                    }
                    "permission" -> result.success(Settings.canDrawOverlays(this))
                    "requestPermission" -> {
                        startActivity(Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION, Uri.parse("package:" + packageName)))
                        result.success(null)
                    }
                    "startOverlay" -> {
                        if (!Settings.canDrawOverlays(this)) result.error("PERMISSION", "Allow display over other apps first", null)
                        else {
                            startForegroundService(Intent(this, IslandService::class.java))
                            result.success(null)
                        }
                    }
                    "stopOverlay" -> { stopService(Intent(this, IslandService::class.java)); result.success(null) }
                    "overlayRunning" -> result.success(IslandService.running)
                    "load" -> result.success(prefs.getString(call.argument<String>("key"), null))
                    "save" -> { prefs.edit().putString(call.argument<String>("key"), call.argument<String>("value")).apply(); result.success(null) }
                    else -> result.notImplemented()
                }
            } catch (e: Exception) { result.error("NATIVE", e.message, null) }
        }
    }
}
