//
//  EventDetails.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//


import SwiftUI

struct EventDetailsView: View {
    let event: Event
    @ObservedObject var vm: EventViewModel
    
    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    //MARK: --- 1. HERO HEADER ---
                    ZStack(alignment: .bottomLeading) {
                        LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
                            .frame(height: 350)
                        
                        Image(systemName: event.image)
                            .font(.system(size: 80))
                            .foregroundColor(.white.opacity(0.2))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text(event.genres.joined(separator: " • ").uppercased())
                                .font(.caption).bold()
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(.ultraThinMaterial)
                                .cornerRadius(8)
                            
                            Text(event.title)
                                .font(.system(size: 36, weight: .bold))
                                .foregroundColor(.white)
                        }
                        .padding(25)
                    }
                    
                    VStack(alignment: .leading, spacing: 30) {
                        //MARK: --- 2. QUICK INFO BAR ---
                        HStack(alignment: .top, spacing: 20) {
                            DetailInfoChip(icon: "calendar", title: "Date", value: event.date.formatted(date: .abbreviated, time: .omitted))
                            DetailInfoChip(icon: "mappin.and.ellipse", title: "Location", value: event.location)
                            DetailInfoChip(icon: "ticket.fill", title: "Sold", value: "\(event.ticketsSold)")
                        }
                        .padding(.top, 25)

                        //MARK: --- 3. DESCRIPTION ---
                        VStack(alignment: .leading, spacing: 12) {
                            Text("About the Event")
                                .font(.title3).bold()
                            Text(event.description)
                                .font(.body)
                                .foregroundColor(.secondary)
                                .lineSpacing(6)
                        }

                        //MARK: --- 4. LINEUP CARDS ---
                        VStack(alignment: .leading, spacing: 15) {
                            Text("The Lineup")
                                .font(.title3).bold()
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 20) {
                                    ForEach(event.lineup, id: \.self) { dj in
                                        VStack(spacing: 10) {
                                            Circle()
                                                .fill(LinearGradient(colors: [.blue.opacity(0.1), .purple.opacity(0.1)], startPoint: .top, endPoint: .bottom))
                                                .frame(width: 70, height: 70)
                                                .overlay(Text(dj.prefix(1)).font(.title2).bold().foregroundColor(.blue))
                                            
                                            Text(dj)
                                                .font(.footnote).bold()
                                        }
                                    }
                                }
                            }
                        }
                        
                        // Bottom Spacing for Floating Button
                        Spacer(minLength: 140)
                    }
                    .padding(.horizontal, 25)
                }
            }
            .ignoresSafeArea(edges: .top)

            //MARK: --- 5. FLOATING GLASS FOOTER ---
            VStack(spacing: 0) {
                Divider()
                HStack(spacing: 20) {
                    Button(action: { vm.cancelTicket(for: event) }) {
                        Image(systemName: "trash")
                            .foregroundColor(.red)
                            .font(.title3)
                            .frame(width: 55, height: 55)
                            .background(Color.red.opacity(0.1))
                            .clipShape(Circle())
                    }

                    Button(action: { vm.buyTicket(for: event) }) {
                        HStack {
                            Text("Get Tickets")
                            Image(systemName: "chevron.right")
                        }
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .frame(height: 55)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(18)
                        .shadow(color: .blue.opacity(0.4), radius: 12, y: 6)
                    }
                }
                .padding(.horizontal, 25)
                .padding(.top, 15)
                .padding(.bottom, 35)
                .background(.ultraThinMaterial)
            }
        }
    }
}

// Reusable Small Component
struct DetailInfoChip: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 4) {
                Image(systemName: icon).font(.caption).foregroundColor(.blue)
                Text(title).font(.caption2).bold().foregroundColor(.secondary).textCase(.uppercase)
            }
            Text(value).font(.subheadline).bold()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    // 1. Create a sample event that matches your app's theme
    let sampleEvent = Event(
        id: "sample-123",
        title: "Ludosoul & Friends",
        description: "Join us for an exclusive night of deep house and afro-tech. This event features a hand-picked lineup of local legends and upcoming artists. Secure your spot now for the most soulful night in Harare!",
        date: Date().addingTimeInterval(86400 * 7), // 7 days from now
        location: "Bulawayo ZITF",
        organizer: "Ludosoul Music Group",
        genres: ["House", "Afro House", "Deep Tech"],
        lineup: ["Ludosoul", "DJ Neo", "Kay-G", "Ash T"],
        ticketsSold: 2500,
        image: "music.note.house.fill"
    )
    
    // 2. Wrap it in a NavigationStack so the 'Back' button area displays correctly
    return NavigationStack {
        EventDetailsView(event: sampleEvent, vm: EventViewModel())
    }
}
