//
//  ReminderController.swift
//  HangingCharacter
//
//  Created by Saiganesh Thamaraikannan on 24/12/26.
//
import AppKit
import SwiftUI
import Combine

@MainActor
final class ReminderController: ObservableObject {
    private var panel: NSPanel?
    private var reminderTask: Task<Void, Never>?
    private var dismissTask: Task<Void, Never>?

    func showReminder() {
        dismiss()

        // Use the display containing the mouse pointer.
        let pointer = NSEvent.mouseLocation

        guard let screen = NSScreen.screens.first(where: {
            $0.frame.contains(pointer)
        }) ?? NSScreen.main else {
            return
        }

        let size = NSSize(width: 420, height: 390)
        let visible = screen.visibleFrame

        let origin = NSPoint(
            x: visible.maxX - size.width - 16,
            y: visible.maxY - size.height
        )

        let newPanel = NSPanel(
            contentRect: NSRect(origin: origin, size: size),
            styleMask: [
                .borderless,
                .nonactivatingPanel
            ],
            backing: .buffered,
            defer: false
        )

        newPanel.isOpaque = false
        newPanel.backgroundColor = .clear
        newPanel.hasShadow = false
        newPanel.level = .floating
        newPanel.hidesOnDeactivate = false
        newPanel.isReleasedWhenClosed = false

        newPanel.collectionBehavior = [
            .canJoinAllSpaces,
            .fullScreenAuxiliary
        ]

        // Let clicks pass through to apps underneath.
        newPanel.ignoresMouseEvents = true

        newPanel.contentView = NSHostingView(
            rootView: ReminderView()
        )

        panel = newPanel
        newPanel.orderFrontRegardless()

        // Hide after eight seconds.
        dismissTask = Task { [weak self] in
            do {
                try await Task.sleep(
                    nanoseconds: 8_000_000_000
                )
            } catch {
                return
            }

            self?.dismiss()
        }
    }

    func start(every seconds: TimeInterval) {
        reminderTask?.cancel()

        let delay = UInt64(
            max(seconds, 1) * 1_000_000_000
        )

        reminderTask = Task { [weak self] in
            while !Task.isCancelled {
                do {
                    try await Task.sleep(
                        nanoseconds: delay
                    )
                } catch {
                    return
                }

                self?.showReminder()
            }
        }
    }

    func stop() {
        reminderTask?.cancel()
        reminderTask = nil
        dismiss()
    }

    func dismiss() {
        dismissTask?.cancel()
        dismissTask = nil

        panel?.orderOut(nil)
        panel = nil
    }
}
