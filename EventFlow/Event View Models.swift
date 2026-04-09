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
        // Load initial data from service
        self.events = eventService.fetchEvents()
        // Load our new specific events
        loadEvents()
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
    
    // 4. Ticket System Logic
    func buyTicket(for event: Event) {
        if let index = events.firstIndex(where: { $0.id == event.id }) {
            events[index].ticketsSold += 1
            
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
                userTickets.removeAll(where: { $0.eventId == event.id })
                print("Successfully cancelled ticket for \(event.title)")
            }
        }
    }

    // FIXED: Moved inside the class and added missing arguments
    func loadEvents() {
        let calendar = Calendar.current
        
        let newEvents = [
            Event(
                id: UUID().uuidString, // Converted UUID to String
                title: "Garden Of House",
                description: "Early Bird: $5 | Phase 1: $10",
                date: calendar.date(from: DateComponents(year: 2026, month: 11, day: 7)) ?? Date(),
                location: "Garden of House, Victoria Falls",
                organizer: "Bulawayo Exclusive Events",
                genres: ["Afrohouse"],
                lineup: ["TBA"],
                ticketsSold: 0,
                image: "leaf.fill"
            ),
            Event(
                id: UUID().uuidString,
                title: "Hinde Soiree",
                description: "Early Bird: $5 | Phase 1: $10 | Phase 2: $25",
                date: calendar.date(from: DateComponents(year: 2026, month: 11, day: 28)) ?? Date(),
                location: "Bulawayo Mystic Gardens",
                organizer: "Hinde Group",
                genres: ["Afrohouse"],
                lineup: ["ASH T", "LUDOSOUL", "KOTWANE HIKWA", "NITEFREAK", "SAMUEL COSMIC"],
                ticketsSold: 0,
                image: "music.note.house.fill"
            ),
            Event(
                id: UUID().uuidString,
                title: "Garden Of House",
                description: "Early Bird: $5 | Phase 1: $10 | Phase 2: $25",
                date: calendar.date(from: DateComponents(year: 2026, month: 8, day: 15)) ?? Date(),
                location: "Bulawayo ZITF Arena",
                organizer: "Garden House",
                genres: ["Afrohouse"],
                lineup: ["TBA"],
                ticketsSold: 0,
                image: "sun.max.fill"
            )
        ]
        
        self.events.append(contentsOf: newEvents)
    }
} 
