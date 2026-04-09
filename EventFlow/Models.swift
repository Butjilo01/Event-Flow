//
//  Models.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//

import Foundation

struct User: Identifiable, Codable {
    let id: String
    let email: String
}

struct Event: Identifiable, Codable {
    let id: String
    var title: String
    var description: String
    var date: Date
    var location: String
    var organizer: String
    var genres: [String]
    var lineup: [String]
    var ticketsSold: Int
    var image: String // Use system name for SF Symbols or local asset name
}

struct Ticket: Identifiable, Codable {
    let id: String
    let eventId: String
    let userId: String
    let qrCodeData: String
}
