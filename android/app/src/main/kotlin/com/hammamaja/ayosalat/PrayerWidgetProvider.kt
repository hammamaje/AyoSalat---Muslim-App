package com.hammamaja.ayosalat

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider
import java.time.Duration
import java.time.LocalDateTime
import java.time.LocalTime
import java.time.format.DateTimeFormatter
import java.util.Locale

/**
 * Android home-screen widget showing next prayer time and all 5 daily prayers.
 *
 * Data is pushed from Flutter via the `home_widget` package and stored in
 * SharedPreferences. This provider reads it and updates the RemoteViews.
 */
class PrayerWidgetProvider : HomeWidgetProvider() {
    private data class PrayerEntry(val name: String, val time: LocalDateTime)

    private fun parsePrayerTime(timeStr: String?, now: LocalDateTime): LocalDateTime? {
        if (timeStr.isNullOrBlank()) return null
        return try {
            val localTime = LocalTime.parse(timeStr, DateTimeFormatter.ofPattern("HH:mm"))
            LocalDateTime.of(now.toLocalDate(), localTime)
        } catch (_: Exception) {
            null
        }
    }

    private data class NextPrayerInfo(
        val name: String,
        val timeText: String,
        val countdownText: String,
    )

    private fun computeNextPrayer(widgetData: SharedPreferences): NextPrayerInfo {
        val now = LocalDateTime.now()

        val prayers = listOfNotNull(
            parsePrayerTime(widgetData.getString("fajr_time", null), now)
                ?.let { PrayerEntry("Subuh", it) },
            parsePrayerTime(widgetData.getString("dhuhr_time", null), now)
                ?.let { PrayerEntry("Dzuhur", it) },
            parsePrayerTime(widgetData.getString("asr_time", null), now)
                ?.let { PrayerEntry("Ashar", it) },
            parsePrayerTime(widgetData.getString("maghrib_time", null), now)
                ?.let { PrayerEntry("Maghrib", it) },
            parsePrayerTime(widgetData.getString("isha_time", null), now)
                ?.let { PrayerEntry("Isya", it) },
        ).sortedBy { it.time }

        if (prayers.isEmpty()) {
            return NextPrayerInfo(name = "–", timeText = "--:--", countdownText = "")
        }

        val next = prayers.firstOrNull { it.time.isAfter(now) }
            ?: PrayerEntry("Subuh", prayers.first().time.plusDays(1))

        val remaining = Duration.between(now, next.time)
        val hours = remaining.toHours()
        val minutes = remaining.minusHours(hours).toMinutes()

        val countdown = if (hours > 0) {
            String.format(Locale.getDefault(), "%dj %dm lagi", hours, minutes)
        } else {
            String.format(Locale.getDefault(), "%dm lagi", minutes)
        }

        val timeText = next.time.format(DateTimeFormatter.ofPattern("HH:mm"))
        return NextPrayerInfo(name = next.name, timeText = timeText, countdownText = countdown)
    }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        val next = computeNextPrayer(widgetData)

        appWidgetIds.forEach { widgetId ->
            val views = RemoteViews(context.packageName, R.layout.prayer_widget).apply {
                setTextViewText(
                    R.id.tv_next_prayer_name,
                    next.name,
                )
                setTextViewText(
                    R.id.tv_next_prayer_time,
                    next.timeText,
                )
                setTextViewText(
                    R.id.tv_countdown,
                    next.countdownText,
                )
                setTextViewText(
                    R.id.tv_city,
                    widgetData.getString("city", ""),
                )
                setTextViewText(
                    R.id.tv_fajr,
                    widgetData.getString("fajr_time", "--:--"),
                )
                setTextViewText(
                    R.id.tv_dhuhr,
                    widgetData.getString("dhuhr_time", "--:--"),
                )
                setTextViewText(
                    R.id.tv_asr,
                    widgetData.getString("asr_time", "--:--"),
                )
                setTextViewText(
                    R.id.tv_maghrib,
                    widgetData.getString("maghrib_time", "--:--"),
                )
                setTextViewText(
                    R.id.tv_isha,
                    widgetData.getString("isha_time", "--:--"),
                )
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
