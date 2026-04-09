//
//  EventFeed.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//
import SwiftUI

struct EventFeedView: View {
    @ObservedObject var vm: EventViewModel
    @State private var searchText = ""
    
    // Filtered events based on search text
    var filteredEvents: [Event] {
        if searchText.isEmpty {
            return vm.events
        } else {
            return vm.events.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.location.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading) {
                    //MARK: Featured Header
                    Text("Featured This Week")
                        .font(.title2).bold()
                        .padding(.horizontal)
                        .padding(.top, 10)
                    
                    ForEach(filteredEvents) { event in
                        NavigationLink(destination: EventDetailsView(event: event, vm: vm)) {
                            VStack(alignment: .leading, spacing: 0) {
                                //MARK: Event Banner
                                Rectangle()
                                    .fill(LinearGradient(colors: [.blue.opacity(0.3), .purple.opacity(0.3)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .frame(height: 150)
                                    .overlay(
                                        Image(systemName: event.image)
                                            .font(.system(size: 50))
                                            .foregroundColor(.white)
                                    )
                                
                                //MARK: Event Info
                                VStack(alignment: .leading, spacing: 5) {
                                    HStack {
                                        Text(event.title)
                                            .font(.title3).bold()
                                            .foregroundColor(.primary)
                                        
                                        Spacer()
                                        
                                        //MARK: Added Price Badge
                                        Text("From $5")
                                            .font(.caption).bold()
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 4)
                                            .background(Color.green.opacity(0.2))
                                            .foregroundColor(.green)
                                            .cornerRadius(5)
                                    }
                                    
                                    HStack {
                                        Label(event.location, systemImage: "mappin.and.ellipse")
                                        Spacer()
                                        Text(event.date.formatted(date: .abbreviated, time: .omitted))
                                    }
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                }
                                .padding()
                                .background(Color(.secondarySystemBackground))
                            }
                            .cornerRadius(15)
                            .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
                            .padding(.horizontal)
                            .padding(.vertical, 8)
                        }
                    }
                }
            }
            .navigationTitle("Discovery")
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search events, artists, or genres")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: NotificationsView()) {
                        Image(systemName: "bell.badge")
                            .symbolRenderingMode(.multicolor)
                    }
                }
            }
        }
    }
}

#Preview {
    let previewVM = EventViewModel()
    return EventFeedView(vm: previewVM)
}
