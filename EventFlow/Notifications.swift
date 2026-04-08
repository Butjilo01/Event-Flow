//
//  Notifications.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//

import SwiftUI

struct NotificationItem: Identifiable {
    let id = UUID()
    let title: String
    let body: String
    let time: String
    var isRead: Bool
}

struct NotificationsView: View {
    @State private var notifications = [
        NotificationItem(title: "Ticket Confirmed! 🎫", body: "Your order for Ludosoul & Friends is successful.", time: "Just now", isRead: false),
        NotificationItem(title: "Event Reminder 🔔", body: "Don't forget: House Night starts in 3 hours!", time: "2h ago", isRead: false),
        NotificationItem(title: "New Event in Harare", body: "Amapiano Sunday was just added by DJ Neo.", time: "Yesterday", isRead: true)
    ]

    var body: some View {
        List {
            ForEach(notifications) { note in
                HStack(alignment: .top, spacing: 15) {
                    ZStack {
                        Circle()
                            .fill(note.isRead ? Color.gray.opacity(0.1) : Color.blue.opacity(0.1))
                            .frame(width: 45, height: 45)
                        Image(systemName: note.isRead ? "bell" : "bell.badge.fill")
                            .foregroundColor(note.isRead ? .secondary : .blue)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(note.title)
                            .font(.subheadline).bold()
                        Text(note.body)
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(note.time)
                            .font(.system(size: 10))
                            .foregroundColor(.blue)
                            .padding(.top, 2)
                    }
                }
                .padding(.vertical, 8)
                .listRowSeparator(.hidden)
            }
        }
        .listStyle(.plain)
        .navigationTitle("Notifications")
    }
}
