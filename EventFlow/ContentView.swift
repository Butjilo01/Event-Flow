//
//  ContentView.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var isLoggedIn = false
    @StateObject var eventVM = EventViewModel()
    
    // This connects directly to the toggle in your SettingsView
    @AppStorage("isOrganizerMode") var isOrganizerMode = false

    var body: some View {
        Group {
            if isLoggedIn {
                TabView {
                    // Tab 1: Discovery
                    EventFeedView(vm: eventVM)
                        .tabItem {
                            Label("Discovery", systemImage: "safari.fill")
                        }

                    // Tab 2: Tickets
                    MyTicketsView(vm: eventVM)
                        .tabItem {
                            Label("My Tickets", systemImage: "ticket.fill")
                        }

                    // Tab 3: Organize (CONDITIONAL)
                    if isOrganizerMode {
                        CreateEventView(vm: eventVM)
                            .tabItem {
                                Label("Organize", systemImage: "plus.app.fill")
                            }
                    }
                    
                    // Tab 4: Settings (REALISTIC)
                    SettingsView()
                        .tabItem {
                            Label("Settings", systemImage: "gearshape.fill")
                        }
                }
                .accentColor(.blue)
            } else {
                NavigationStack {
                    SignupView(isLoggedIn: $isLoggedIn)
                }
            }
        }
    }
}
