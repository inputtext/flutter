package com.example.pixelpulse

import android.app.*
import android.content.*
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.drawable.GradientDrawable
import android.os.*
import android.provider.Settings
import android.view.*
import android.widget.TextView

class IslandService : Service() {
    companion object { @Volatile var running = false }
    private var manager: WindowManager? = null
    private var capsule: TextView? = null
    private var params: WindowManager.LayoutParams? = null
    private var expanded = false
    private var level = -1
    private var plugged = false
    private var registered = false
    private val receiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            val raw = intent?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: -1
            val scale = intent?.getIntExtra(BatteryManager.EXTRA_SCALE, 100) ?: 100
            level = if (raw >= 0 && scale > 0) raw * 100 / scale else -1
            plugged = (intent?.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0) ?: 0) != 0
            render()
        }
    }
    private fun dp(n: Int) = (n * resources.displayMetrics.density).toInt()
    override fun onBind(intent: Intent?): IBinder? = null
    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == "stop") { stopSelf(); return START_NOT_STICKY }
        if (!Settings.canDrawOverlays(this)) { stopSelf(); return START_NOT_STICKY }
        val nm = getSystemService(NotificationManager::class.java)
        nm.createNotificationChannel(NotificationChannel("island", "PixelPulse island", NotificationManager.IMPORTANCE_LOW))
        val stop = PendingIntent.getService(this, 1, Intent(this, IslandService::class.java).setAction("stop"), PendingIntent.FLAG_IMMUTABLE)
        val open = PendingIntent.getActivity(this, 2, Intent(this, MainActivity::class.java), PendingIntent.FLAG_IMMUTABLE)
        startForeground(41, Notification.Builder(this, "island")
            .setSmallIcon(android.R.drawable.ic_dialog_info).setContentTitle("PixelPulse is active")
            .setContentText("Tap to open settings").setContentIntent(open).setOngoing(true)
            .addAction(Notification.Action.Builder(null, "Stop", stop).build()).build())
        if (capsule != null) return START_NOT_STICKY
        try {
            manager = getSystemService(WINDOW_SERVICE) as WindowManager
            val view = TextView(this).apply {
                gravity = Gravity.CENTER
                setTextColor(Color.WHITE)
                textSize = 12f
                background = GradientDrawable().apply { setColor(Color.rgb(20,22,21)); cornerRadius = dp(32).toFloat() }
                setOnClickListener { expanded = !expanded; render() }
            }
            val p = WindowManager.LayoutParams(dp(132), dp(36), WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                PixelFormat.TRANSLUCENT)
            p.gravity = Gravity.TOP or Gravity.CENTER_HORIZONTAL
            p.y = dp(8)
            p.layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS
            manager?.addView(view, p)
            capsule = view
            params = p
            registerReceiver(receiver, IntentFilter(Intent.ACTION_BATTERY_CHANGED), Context.RECEIVER_NOT_EXPORTED)
            registered = true
            running = true
            render()
        } catch (e: Exception) { stopSelf() }
        return START_NOT_STICKY
    }
    private fun render() {
        val v = capsule ?: return
        val p = params ?: return
        val battery = if (level < 0) "—" else "$level%"
        v.text = if (expanded) "PixelPulse   •   " + (if (plugged) "Plugged in" else "Battery") + "  " + battery else (if (plugged) "⚡  " else "•  ") + battery
        p.width = dp(if (expanded) 280 else 132)
        p.height = dp(if (expanded) 64 else 36)
        try { manager?.updateViewLayout(v, p) } catch (_: Exception) { stopSelf() }
    }
    override fun onDestroy() {
        running = false
        if (registered) unregisterReceiver(receiver)
        capsule?.let { try { manager?.removeView(it) } catch (_: Exception) {} }
        capsule = null
        stopForeground(STOP_FOREGROUND_REMOVE)
        super.onDestroy()
    }
}
