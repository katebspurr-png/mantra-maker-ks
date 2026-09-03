import SwiftUI
import UIKit

struct ProfileView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @EnvironmentObject var appState: AppState
    @Environment(\.colorScheme) var colorScheme
    @State private var showingThemeSettings = false
    @State private var showingMyAffirmations = false
    @State private var showingImportRecordings = false
    @State private var showingMusicCredits = false
    @State private var showingNameEditor = false
    @ObservedObject private var notificationManager = NotificationManager.shared
    @AppStorage("userDisplayName") private var userDisplayName = ""
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Text("Profile")
                    .font(.resDisplay)
                    .foregroundColor(.resText)
                    .padding(.horizontal, ResSpacing.screen)
                    .padding(.top, 28)
                    .padding(.bottom, 24)
                
                // User Card
                userCard
                    .padding(.horizontal, ResSpacing.screen)
                
                // Import Recordings Button
                Button(action: {
                    HapticManager.shared.buttonTap()
                    showingImportRecordings = true
                }) {
                    HStack(spacing: 16) {
                        Image(systemName: "square.and.arrow.down")
                            .font(.system(size: 20))
                            .foregroundColor(themeManager.selectedTheme.primaryColor)
                            .frame(width: 28, height: 28)
                        
                        VStack(alignment: .leading, spacing: 3) {
                            Text("Import Recordings")
                                .font(.resBodyMd)
                                .foregroundColor(.themedText(theme: themeManager.selectedTheme, colorScheme: colorScheme))
                            Text("Bring in your existing recordings")
                                .font(.resCaption)
                                .foregroundColor(.themedTextMuted(theme: themeManager.selectedTheme, colorScheme: colorScheme))
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .font(.system(size: 14))
                            .foregroundColor(.themedTextMuted(theme: themeManager.selectedTheme, colorScheme: colorScheme))
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 16)
                    .background(Color.themedCard(theme: themeManager.selectedTheme, colorScheme: colorScheme))
                    .overlay(
                        RoundedRectangle(cornerRadius: ResRadius.md)
                            .stroke(Color.themedBorder(theme: themeManager.selectedTheme, colorScheme: colorScheme), lineWidth: 1)
                    )
                    .cornerRadius(ResRadius.md)
                }
                .buttonStyle(.plain)
                .padding(.horizontal, ResSpacing.screen)
                .padding(.top, 28)
                
                // My Affirmations Button
                Button(action: {
                    HapticManager.shared.buttonTap()
                    showingMyAffirmations = true
                }) {
                    HStack(spacing: 16) {
                        Image(systemName: "layers.fill")
                            .font(.system(size: 20))
                            .foregroundColor(themeManager.selectedTheme.primaryColor)
                            .frame(width: 28, height: 28)
                        
                        VStack(alignment: .leading, spacing: 3) {
                            Text("My Affirmations")
                                .font(.resBodyMd)
                                .foregroundColor(.themedText(theme: themeManager.selectedTheme, colorScheme: colorScheme))
                            
                            let affirmationCount = Dictionary(grouping: appState.recordings.filter { $0.affirmationId != nil }) { $0.affirmationId! }.count
                            Text("\(affirmationCount) \(affirmationCount == 1 ? "affirmation" : "affirmations") · Multiple takes")
                                .font(.resCaption)
                                .foregroundColor(.themedTextMuted(theme: themeManager.selectedTheme, colorScheme: colorScheme))
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .font(.system(size: 14))
                            .foregroundColor(.themedTextMuted(theme: themeManager.selectedTheme, colorScheme: colorScheme))
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 16)
                    .background(Color.themedCard(theme: themeManager.selectedTheme, colorScheme: colorScheme))
                    .overlay(
                        RoundedRectangle(cornerRadius: ResRadius.md)
                            .stroke(Color.themedBorder(theme: themeManager.selectedTheme, colorScheme: colorScheme), lineWidth: 1)
                    )
                    .cornerRadius(ResRadius.md)
                }
                .buttonStyle(PlainButtonStyle())
                .padding(.horizontal, ResSpacing.screen)
                .padding(.top, 28)
                
                // Theme Settings Button
                Button(action: {
                    HapticManager.shared.buttonTap()
                    showingThemeSettings = true
                }) {
                    HStack(spacing: 16) {
                        // Theme preview
                        HStack(spacing: -8) {
                            Circle()
                                .fill(themeManager.selectedTheme.primaryColor)
                                .frame(width: 28, height: 28)
                            Circle()
                                .fill(themeManager.selectedTheme.secondaryColor)
                                .frame(width: 28, height: 28)
                        }
                        
                        VStack(alignment: .leading, spacing: 3) {
                            Text("Theme")
                                .font(.resBodyMd)
                                .foregroundColor(.themedText(theme: themeManager.selectedTheme, colorScheme: colorScheme))
                            Text("\(themeManager.selectedTheme.icon) \(themeManager.selectedTheme.displayName) · \(themeManager.colorSchemeMode.displayName)")
                                .font(.resCaption)
                                .foregroundColor(.themedTextMuted(theme: themeManager.selectedTheme, colorScheme: colorScheme))
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .font(.system(size: 14))
                            .foregroundColor(.themedTextMuted(theme: themeManager.selectedTheme, colorScheme: colorScheme))
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 16)
                    .background(Color.themedCard(theme: themeManager.selectedTheme, colorScheme: colorScheme))
                    .overlay(
                        RoundedRectangle(cornerRadius: ResRadius.md)
                            .stroke(Color.themedBorder(theme: themeManager.selectedTheme, colorScheme: colorScheme), lineWidth: 1)
                    )
                    .cornerRadius(ResRadius.md)
                }
                .buttonStyle(PlainButtonStyle())
                .padding(.horizontal, ResSpacing.screen)
                .padding(.top, 28)
                
                // Playback + Preferences, backed by live settings
                PlaybackSummaryGroup(audioManager: appState.audioManager)
                    .padding(.horizontal, ResSpacing.screen)
                    .padding(.top, 24)
                
                PreferencesGroup(
                    audioManager: appState.audioManager,
                    notificationManager: notificationManager
                )
                .padding(.horizontal, ResSpacing.screen)
                .padding(.top, 24)
                
                // Music Credits
                Button(action: {
                    HapticManager.shared.buttonTap()
                    showingMusicCredits = true
                }) {
                    Text("Music credits")
                        .font(.resBodySm)
                        .foregroundColor(.resTextSoft)
                        .frame(maxWidth: .infinity)
                        .frame(height: 46)
                        .background(Color.clear)
                        .overlay(
                            RoundedRectangle(cornerRadius: ResRadius.md)
                                .stroke(Color.resBorder, lineWidth: 1)
                        )
                }
                .buttonStyle(PlainButtonStyle())
                .padding(.horizontal, ResSpacing.screen)
                .padding(.top, 24)
            }
            .padding(.bottom, ResTabBar.height + 20)
        }
        .background(Color.themedBg(theme: themeManager.selectedTheme, colorScheme: colorScheme))
        .sheet(isPresented: $showingThemeSettings) {
            ThemeSettingsView()
                .environmentObject(themeManager)
        }
        .sheet(isPresented: $showingMyAffirmations) {
            MyAffirmationsView()
                .environmentObject(appState)
        }
        .sheet(isPresented: $showingImportRecordings) {
            ImportRecordingsView()
                .environmentObject(appState)
        }
        .sheet(isPresented: $showingMusicCredits) {
            MusicCreditsView()
        }
        .sheet(isPresented: $showingNameEditor) {
            NameEditorView(name: $userDisplayName)
        }
        .alert("Notifications are off", isPresented: $notificationManager.showingPermissionDenied) {
            Button("Not now", role: .cancel) { }
            Button("Open Settings") {
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    UIApplication.shared.open(url)
                }
            }
        } message: {
            Text("To receive your daily invitation, turn on notifications for Resonance in Settings.")
        }
        .task {
            await notificationManager.refreshFromSystemSettings()
        }
    }
    
    private var trimmedName: String {
        userDisplayName.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    var userCard: some View {
        Button(action: {
            HapticManager.shared.buttonTap()
            showingNameEditor = true
        }) {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.resBgWarm)
                    .frame(width: 52, height: 52)
                
                if let initial = trimmedName.first {
                    Text(String(initial).uppercased())
                        .font(.custom("CormorantGaramond-Italic", size: 22))
                        .foregroundColor(.resWarm)
                } else {
                    Image(systemName: "circle.circle")
                        .font(.system(size: 21, weight: .light))
                        .foregroundColor(.resWarm)
                }
            }
            
            VStack(alignment: .leading, spacing: 1) {
                Text(trimmedName.isEmpty ? "Add your name" : trimmedName)
                    .font(.resSerif16)
                    .foregroundColor(trimmedName.isEmpty ? .resTextMuted : .resText)
                
                Text("Stays on this device")
                    .font(.resSemiboldSm)
                    .foregroundColor(.resTextMuted)
            }
            
            Spacer()
            
            Image(systemName: "pencil")
                .font(.system(size: 13))
                .foregroundColor(.resTextMuted)
        }
        .padding(20)
        .background(Color.resCard)
        .overlay(
            RoundedRectangle(cornerRadius: ResRadius.lg)
                .stroke(Color.resBorder, lineWidth: 1)
        )
        .cornerRadius(ResRadius.lg)
        }
        .buttonStyle(PlainButtonStyle())
    }
    

}

// MARK: - Setting Row Model
struct SettingRow {
    let icon: String
    let label: String
    let detail: String?
    var toggle: Binding<Bool>? = nil
    /// Only rows that actually lead somewhere show a chevron.
    var showsChevron: Bool = false
}

// MARK: - Settings Group
struct SettingsGroupView: View {
    let title: String
    let rows: [SettingRow]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title.uppercased())
                .font(.resMicro)
                .foregroundColor(.resTextMuted)
                .kerning(0.07)
            
            VStack(spacing: 0) {
                ForEach(Array(rows.enumerated()), id: \.offset) { index, row in
                    if index > 0 {
                        Rectangle()
                            .fill(Color.resBorder)
                            .frame(height: 1)
                            .padding(.leading, 48)
                    }
                    
                    if let toggle = row.toggle {
                        ToggleRow(
                            icon: row.icon,
                            label: row.label,
                            detail: row.detail,
                            isOn: toggle
                        )
                        .padding(.horizontal, 16)
                    } else {
                        settingRowView(row: row)
                    }
                }
            }
            .background(Color.resCard)
            .overlay(
                RoundedRectangle(cornerRadius: ResRadius.lg)
                    .stroke(Color.resBorder, lineWidth: 1)
            )
            .cornerRadius(ResRadius.lg)
        }
    }
    
    func settingRowView(row: SettingRow) -> some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 9)
                    .fill(Color.resBgDim)
                    .frame(width: 34, height: 34)
                
                Image(systemName: row.icon)
                    .font(.system(size: 15))
                    .foregroundColor(.resTextSoft)
            }
            
            VStack(alignment: .leading, spacing: 1) {
                Text(row.label)
                    .font(.resBodyMd)
                    .foregroundColor(.resText)
                
                if let detail = row.detail {
                    Text(detail)
                        .font(.resCaption)
                        .foregroundColor(.resTextMuted)
                }
            }
            
            Spacer()
            
            if row.showsChevron {
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(.resTextMuted)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

// MARK: - Playback Summary
/// Read-only mirror of the playback defaults the user sets from the player's
/// options sheet. Observes AudioManager so the values are never stale.
struct PlaybackSummaryGroup: View {
    @ObservedObject var audioManager: AudioManager
    
    var body: some View {
        SettingsGroupView(
            title: "Playback",
            rows: [
                SettingRow(icon: "repeat", label: "Default loop", detail: loopDescription),
                SettingRow(icon: "clock", label: "Playback timer", detail: timerDescription)
            ]
        )
    }
    
    private var loopDescription: String {
        switch audioManager.playbackMode {
        case .once:
            return "Play once"
        case .loop:
            return "Loop until stopped"
        case .repeatCount:
            let times = audioManager.repeatCount
            return "Repeat \(times) \(times == 1 ? "time" : "times")"
        case .duration:
            return "Loop for a set time"
        }
    }
    
    private var timerDescription: String {
        guard audioManager.playbackMode == .duration else { return "No limit" }
        let minutes = max(1, Int(audioManager.durationLimitSeconds / 60))
        return "\(minutes) \(minutes == 1 ? "minute" : "minutes")"
    }
}

// MARK: - Preferences
struct PreferencesGroup: View {
    @ObservedObject var audioManager: AudioManager
    @ObservedObject var notificationManager: NotificationManager
    
    var body: some View {
        SettingsGroupView(
            title: "Preferences",
            rows: [
                SettingRow(
                    icon: "bell",
                    label: "Notifications",
                    detail: "Gentle daily invitation at \(NotificationManager.reminderTimeDescription)",
                    toggle: notificationsBinding
                ),
                SettingRow(
                    icon: "speaker.wave.2",
                    label: "Auto-save settings",
                    detail: "Remember my playback choices",
                    toggle: autosaveBinding
                )
            ]
        )
    }
    
    private var notificationsBinding: Binding<Bool> {
        Binding(
            get: { notificationManager.isEnabled },
            set: { newValue in
                Task { await notificationManager.setEnabled(newValue) }
            }
        )
    }
    
    private var autosaveBinding: Binding<Bool> {
        Binding(
            get: { audioManager.autosavePlaybackDefaults },
            set: { audioManager.setAutosavePlaybackDefaults($0) }
        )
    }
}

// MARK: - Name Editor
struct NameEditorView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var name: String
    @State private var draft: String = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("Your name")
                    .font(.resDisplay)
                    .foregroundColor(.resText)
                
                Spacer()
                
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.resTextMuted)
                }
            }
            .padding(.horizontal, ResSpacing.screen)
            .padding(.top, 28)
            .padding(.bottom, 8)
            
            Text("Only used to greet you here. It stays on this device.")
                .font(.resBodySm)
                .foregroundColor(.resTextSoft)
                .padding(.horizontal, ResSpacing.screen)
                .padding(.bottom, 24)
            
            TextField("Name", text: $draft)
                .font(.resSerif16)
                .foregroundColor(.resText)
                .textInputAutocapitalization(.words)
                .disableAutocorrection(true)
                .submitLabel(.done)
                .onSubmit(save)
                .padding(16)
                .background(Color.resCard)
                .overlay(
                    RoundedRectangle(cornerRadius: ResRadius.md)
                        .stroke(Color.resBorder, lineWidth: 1)
                )
                .cornerRadius(ResRadius.md)
                .padding(.horizontal, ResSpacing.screen)
            
            Button(action: save) {
                Text("Save")
                    .font(.resSemibold)
                    .foregroundColor(.resBg)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .background(Color.resText)
                    .cornerRadius(ResRadius.md)
            }
            .buttonStyle(PlainButtonStyle())
            .padding(.horizontal, ResSpacing.screen)
            .padding(.top, 16)
            
            Spacer()
        }
        .background(Color.resBg)
        .onAppear { draft = name }
    }
    
    private func save() {
        name = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        dismiss()
    }
}
