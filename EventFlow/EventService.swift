//
//  EventService.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//

import Foundation

class EventService {
    
    func fetchEvents() -> [Event] {
        return [
            Event(
                id: UUID().uuidString,
                title: "Ludosoul & Friends",
                description: "An exclusive night of deep house and soulful vibes.",
                date: Calendar.current.date(byAdding: .day, value: 5, to: Date()) ?? Date(),
                location: "Harare",
                organizer: "DJ Butjilo",
                genres: ["House", "Afro House"],
                lineup: ["DJ Butjilo", "DJ Neo", "DJ Kay"],
                ticketsSold: 42,
                image: "music.note.house"
            ),
            Event(
                id: UUID().uuidString,
                title: "House Night",
                description: "Electronic energy at the heart of the city.",
                date: Calendar.current.date(byAdding: .day, value: 12, to: Date()) ?? Date(),
                location: "Club Mirage",
                organizer: "Mirage Events",
                genres: ["House", "Techno"],
                lineup: ["DJ Kay", "Guest DJ"],
                ticketsSold: 15,
                image: "speaker.wave.3"
            )
        ]
    }
    
    func createEvent(_ event: Event, completion: @escaping (Bool) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            print("Event '\(event.title)' successfully saved to the server.")
            completion(true)
        }
    }
}
