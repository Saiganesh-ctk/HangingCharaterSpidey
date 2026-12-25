//
//  WebReminderApp.swift
//  HangingCharacter
//
//  Created by Saiganesh Thamaraikannan on 24/12/26.
//
import SwiftUI
import AppKit

@main
struct WebReminderApp: App {
    @StateObject private var reminder = ReminderController()

    var body: some Scene {
        MenuBarExtra(
            "Web Reminder",
            systemImage: "arrow.down.circle.fill"
        ) {
            Button("Show Reminder Now") {
                reminder.showReminder()
            }

            Divider()

            Button("Remind Every 30 Minutes") {
                reminder.start(every: 30 * 60)
            }

            Button("Test Every 10 Seconds") {
                reminder.start(every: 10)
            }

            Button("Stop Reminders") {
                reminder.stop()
            }
            Button("Dismiss Current Reminder") {
                reminder.dismiss()
            }

            Divider()

            Button("Quit") {
                reminder.stop()
                NSApplication.shared.terminate(nil)
            }
            .keyboardShortcut("q")
        }
    }
}
