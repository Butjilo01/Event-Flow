//
//  Event View Models.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//

import Foundation
import Combine
import SwiftUI

class EventViewModel: ObservableObject {
    // 1. Properties
    @Published var events: [Event] = []
    @Published var userTickets: [Ticket] = []
    
    // 2. Service Initialization
    private let eventService = EventService()

    init() {
        // Load initial data
        self.events = eventService.fetchEvents()
    }

    // 3. Event Management Logic
    func addNewEvent(event: Event) {
        eventService.createEvent(event) { success in
            if success {
                DispatchQueue.main.async {
                    self.events.append(event)
                }
            }
        }
    }
    
    // 4. Ticket System Logic (Keep this from the first version!)
    func buyTicket(for event: Event) {
        if let index = events.firstIndex(where: { $0.id == event.id }) {
            // Increase ticket count
            events[index].ticketsSold += 1
            
            // Create the ticket object
            let newTicket = Ticket(
                id: UUID().uuidString,
                eventId: event.id,
                userId: "current_user_123",
                qrCodeData: "EVENTFLOW-\(event.id)-\(UUID().uuidString)"
            )
            
            userTickets.append(newTicket)
            print("Successfully bought ticket for \(event.title)")
        }
    }
    
    func cancelTicket(for event: Event) {
        if let index = events.firstIndex(where: { $0.id == event.id }) {
            if events[index].ticketsSold > 0 {
                events[index].ticketsSold -= 1
                // Remove the ticket from user's list
                userTickets.removeAll(where: { $0.eventId == event.id })
                print("Successfully cancelled ticket for \(event.title)")
            }
        }
    }
}
