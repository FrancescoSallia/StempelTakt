package de.deinefirma.stempeltakt

import android.Manifest
import android.content.pm.PackageManager
import android.os.Build
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    private val notification by lazy { ShiftNotification(this) }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "stempeltakt/shift")
            .setMethodCallHandler { call, result ->
                if (call.method != "sync") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                if (call.arguments == null) {
                    notification.cancel()
                } else if (canNotify()) {
                    notification.show(
                        call.argument<Number>("start")!!.toLong(),
                        call.argument<String>("category")!!,
                        call.argument<String>("since")!!,
                        call.argument<Number>("timerStart")?.toLong(),
                        call.argument<String>("frozen")
                    )
                }
                result.success(null)
            }
    }

    // Erst bei einer laufenden Schicht fragen. Nach dem Systemdialog löst
    // Flutter beim Fortsetzen einen Abgleich mit der aktuellen Buchung aus.
    // Eine Ablehnung darf weder die Buchung blockieren noch erneut nachfragen.
    private fun canNotify(): Boolean {
        if (Build.VERSION.SDK_INT < 33 ||
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED
        ) return true

        val preferences = getPreferences(MODE_PRIVATE)
        if (!preferences.getBoolean("askedForNotifications", false)) {
            preferences.edit().putBoolean("askedForNotifications", true).apply()
            requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 7412)
        }
        return false
    }
}
