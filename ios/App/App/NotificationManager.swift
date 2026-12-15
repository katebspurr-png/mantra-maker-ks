import Foundation
import UserNotifications

/// Schedules the single daily reminder offered in Profile → Preferences.
@MainActor
class NotificationManager: ObservableObject {
    static let shared = NotificationManager()

    private enum Defaults {
        static let enabledKey = "dailyReminderEnabled"
    }

    private let requestIdentifier = "resonance.dailyReminder"

    /// Hour the reminder fires, in the user's local calendar.
    static let reminderHour = 9
    static let reminderMinute = 0

    @Published private(set) var isEnabled: Bool = false

    /// Set when the user asked for reminders but has notifications turned off in Settings.
    @Published var showingPermissionDenied = false

    private init() {
        isEnabled = UserDefaults.standard.bool(forKey: Defaults.enabledKey)
    }

    /// The reminder time, formatted for display next to the toggle.
    static var reminderTimeDescription: String {
        var components = DateComponents()
        components.hour = reminderHour
        components.minute = reminderMinute

        guard let date = Calendar.current.date(from: components) else { return "" }

        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    /// Re-syncs the toggle with the system: the user may have revoked notifications
    /// in Settings since they last opened the app.
    func refreshFromSystemSettings() async {
        guard isEnabled else { return }

        let settings = await UNUserNotificationCenter.current().notificationSettings()
        guard settings.authorizationStatus == .authorized ||
              settings.authorizationStatus == .provisional else {
            persist(false)
            return
        }

        // Authorized but nothing pending (e.g. restored from a backup) — reschedule.
        let pending = await UNUserNotificationCenter.current().pendingNotificationRequests()
        if !pending.contains(where: { $0.identifier == requestIdentifier }) {
            scheduleDailyReminder()
        }
    }

    func setEnabled(_ enabled: Bool) async {
        guard enabled else {
            cancelDailyReminder()
            persist(false)
            return
        }

        let center = UNUserNotificationCenter.current()
        let settings = await center.notificationSettings()

        switch settings.authorizationStatus {
        case .notDetermined:
            let granted = (try? await center.requestAuthorization(options: [.alert, .sound])) ?? false
            if granted {
                scheduleDailyReminder()
                persist(true)
            } else {
                persist(false)
            }
        case .denied:
            persist(false)
            showingPermissionDenied = true
        default:
            scheduleDailyReminder()
            persist(true)
        }
    }

    private func scheduleDailyReminder() {
        let content = UNMutableNotificationContent()
        content.title = "Resonance"
        content.body = "A quiet moment is waiting whenever you are."
        content.sound = .default

        var components = DateComponents()
        components.hour = Self.reminderHour
        components.minute = Self.reminderMinute

        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
        let request = UNNotificationRequest(identifier: requestIdentifier,
                                            content: content,
                                            trigger: trigger)

        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: [requestIdentifier])
        center.add(request)
    }

    private func cancelDailyReminder() {
        UNUserNotificationCenter.current()
            .removePendingNotificationRequests(withIdentifiers: [requestIdentifier])
    }

    private func persist(_ enabled: Bool) {
        isEnabled = enabled
        UserDefaults.standard.set(enabled, forKey: Defaults.enabledKey)
    }
}
