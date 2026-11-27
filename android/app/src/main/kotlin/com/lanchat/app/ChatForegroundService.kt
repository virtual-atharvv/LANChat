package com.lanchat.app

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.IBinder
import androidx.core.app.NotificationCompat

/**
 * Persistent, battery-aware foreground service that keeps the local WebSocket
 * server and mDNS/UDP listeners alive when LANChat is backgrounded.
 */
class ChatForegroundService : Service() {

    companion object {
        const val CHANNEL_ID = "lanchat_mesh_service"
        const val NOTIFICATION_ID = 45820
        const val ACTION_START = "com.lanchat.app.START_MESH"
        const val ACTION_STOP = "com.lanchat.app.STOP_MESH"
        const val EXTRA_PEER_COUNT = "peer_count"

        fun start(context: Context, peerCount: Int = 0) {
            val intent = Intent(context, ChatForegroundService::class.java).apply {
                action = ACTION_START
                putExtra(EXTRA_PEER_COUNT, peerCount)
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        }

        fun stop(context: Context) {
            val intent = Intent(context, ChatForegroundService::class.java).apply {
                action = ACTION_STOP
            }
            context.startService(intent)
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        ensureChannel()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            stopForeground(STOP_FOREGROUND_REMOVE)
            stopSelf()
            return START_NOT_STICKY
        }

        val peerCount = intent?.getIntExtra(EXTRA_PEER_COUNT, 0) ?: 0
        val notification = buildNotification(peerCount)

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(
                NOTIFICATION_ID,
                notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC
            )
        } else {
            startForeground(NOTIFICATION_ID, notification)
        }
        return START_STICKY
    }

    private fun buildNotification(peerCount: Int): Notification {
        val launchIntent = Intent(this, MainActivity::class.java)
        val pendingIntent = PendingIntent.getActivity(
            this,
            0,
            launchIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val statusText = if (peerCount == 1) {
            "Mesh active • 1 nearby peer"
        } else {
            "Mesh active • $peerCount nearby peers"
        }

        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setContentTitle("LANChat")
            .setContentText(statusText)
            .setSmallIcon(android.R.drawable.stat_notify_chat)
            .setOngoing(true)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .setContentIntent(pendingIntent)
            .build()
    }

    private fun ensureChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val manager = getSystemService(NotificationManager::class.java)
            val channel = NotificationChannel(
                CHANNEL_ID,
                "LANChat Mesh Service",
                NotificationManager.IMPORTANCE_LOW
            ).apply {
                description = "Keeps local Wi-Fi chat mesh connected in the background"
                setShowBadge(false)
            }
            manager?.createNotificationChannel(channel)
        }
    }
}
