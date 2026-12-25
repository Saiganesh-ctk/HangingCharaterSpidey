//
//  ReminderView.swift
//  HangingCharacter
//
//  Created by Saiganesh Thamaraikannan on 24/12/26.
//
import SwiftUI

struct ReminderView: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    @State private var entered = false
    @State private var showMessage = false

    var body: some View {
        ZStack(alignment: .topTrailing) {
            // Hanging web and character.
            VStack(spacing: 0) {
                Rectangle()
                    .fill(.white.opacity(0.9))
                    .frame(width: 2, height: 130)

                Image("HangingCharacter")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 145, height: 180)
                    .accessibilityHidden(true)
            }
            .padding(.trailing, 18)
            .offset(y: entered ? 0 : -340)

            // Reminder card.
            VStack(alignment: .leading, spacing: 8) {
                Label("Water break", systemImage: "drop.fill")
                    .font(.headline)
                    .foregroundStyle(.blue)

                Text("Your friendly neighborhood reminder.")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text("Time to drink some water 💧")
                    .font(.body.weight(.medium))
            }
            .padding(16)
            .frame(width: 195, alignment: .leading)
            .background(
                .regularMaterial,
                in: RoundedRectangle(cornerRadius: 16)
            )
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .stroke(.white.opacity(0.3), lineWidth: 1)
            }
            .shadow(
                color: .black.opacity(0.15),
                radius: 10,
                y: 5
            )
            .padding(.top, 190)
            .padding(.trailing, 175)
            .opacity(showMessage ? 1 : 0)
            .offset(y: showMessage ? 0 : 12)
        }
        .frame(
            width: 420,
            height: 390,
            alignment: .topTrailing
        )
        .clipped()
        .task {
            withAnimation(
                reduceMotion
                    ? nil
                    : .spring(
                        response: 0.8,
                        dampingFraction: 0.72
                    )
            ) {
                entered = true
            }

            do {
                try await Task.sleep(
                    nanoseconds: 650_000_000
                )
            } catch {
                return
            }

            withAnimation(
                reduceMotion
                    ? nil
                    : .easeOut(duration: 0.25)
            ) {
                showMessage = true
            }
        }
    }
}
