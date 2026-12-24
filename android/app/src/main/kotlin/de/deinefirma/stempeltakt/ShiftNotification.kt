package de.deinefirma.stempeltakt

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build
import android.os.SystemClock
import android.widget.RemoteViews
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

internal class ShiftNotification(private val context: Context) {
    private val manager = context.getSystemService(NotificationManager::class.java)
    private val channelId = "active_shift"
    private val notificationId = 7411

    fun cancel() = manager.cancel(notificationId)

    @Suppress("DEPRECATION")
    fun show(start: Long, category: String, since: String, timerStart: Long?, frozen: String?) {
        if (!manager.areNotificationsEnabled()) return
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                channelId, context.getString(R.string.shift_channel), NotificationManager.IMPORTANCE_LOW
            ).apply {
                setShowBadge(false)
                lockscreenVisibility = Notification.VISIBILITY_PUBLIC
            }
            manager.createNotificationChannel(channel)
            Notification.Builder(context, channelId)
        } else {
            Notification.Builder(context).setPriority(Notification.PRIORITY_LOW)
        }

        // Der Chronometer erwartet die Zeit seit dem Gerätestart inklusive
        // Tiefschlaf. Die gespeicherte Startzeit ist dagegen eine Kalenderzeit.
        // Android zählt anschließend selbst weiter, ohne Hintergrunddienst.
        val elapsed = (System.currentTimeMillis() - (timerStart ?: start)).coerceAtLeast(0L)
        val time = SimpleDateFormat("HH:mm", Locale.getDefault()).format(Date(start))
        val panel = RemoteViews(context.packageName, R.layout.shift_notification).apply {
            setTextViewText(R.id.shift_category, category)
            setTextViewText(R.id.shift_since, context.getString(R.string.shift_since_short, time))
            setChronometer(R.id.shift_elapsed, SystemClock.elapsedRealtime() - elapsed, null, frozen == null)
            if (frozen != null) setTextViewText(R.id.shift_elapsed, frozen)
        }
        val openApp = PendingIntent.getActivity(
            context, 0, Intent(context, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_SINGLE_TOP
            }, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        // Auch Geräte mit eigener Systemdarstellung erhalten die Standardfelder.
        // Dieselbe ID ersetzt die Anzeige bei Sprachwechsel oder App-Rückkehr.
        val notification = builder
            .setSmallIcon(R.drawable.shift_symbol)
            .setColor(context.getColor(R.color.stempeltakt_ink))
            .setContentTitle(category)
            .setContentText(since)
            .setContentIntent(openApp)
            .setWhen(start)
            .setShowWhen(false)
            .setCustomContentView(panel)
            .setCustomBigContentView(panel)
            .setStyle(Notification.DecoratedCustomViewStyle())
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .setCategory(Notification.CATEGORY_STATUS)
            .setOnlyAlertOnce(true)
            .setOngoing(true)
            .build()
        manager.notify(notificationId, notification)
    }
}
