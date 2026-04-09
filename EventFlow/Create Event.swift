//
//  Create Event.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//

import SwiftUI

struct CreateEventView: View {
    @ObservedObject var vm: EventViewModel
    @Environment(\.dismiss) var dismiss
    
    // Form States
    @State private var title = ""
    @State private var description = ""
    @State private var location = ""
    @State private var date = Date()
    @State private var organizer = "Ludosoul & Friends"
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                Form {
                    // --- 1. GENERAL INFO ---
                    Section {
                        VStack(alignment: .leading, spacing: 15) {
                            HStack {
                                Image(systemName: "pencil.and.outline")
                                    .foregroundColor(.blue)
                                TextField("Event Title", text: $title)
                                    .font(.headline)
                            }
                            
                            Divider()
                            
                            HStack {
                                Image(systemName: "mappin.and.ellipse")
                                    .foregroundColor(.blue)
                                TextField("Location (e.g. Harare)", text: $location)
                            }
                        }
                        .padding(.vertical, 5)
                    } header: {
                        Text("Basic Details")
                    }

                    // --- 2. DATE & TIME ---
                    Section {
                        DatePicker("Event Date", selection: $date, displayedComponents: .date)
                            .tint(.blue)
                        
                        HStack {
                            Text("Organizer")
                            Spacer()
                            TextField("Name", text: $organizer)
                                .multilineTextAlignment(.trailing)
                                .foregroundColor(.secondary)
                        }
                    } header: {
                        Text("Schedule & Host")
                    }

                    // --- 3. DESCRIPTION ---
                    Section {
                        TextEditor(text: $description)
                            .frame(minHeight: 100)
                            .overlay(
                                Group {
                                    if description.isEmpty {
                                        Text("Tell people what to expect...")
                                            .foregroundColor(.gray.opacity(0.5))
                                            .padding(.top, 8)
                                            .padding(.leading, 5)
                                    }
                                }, alignment: .topLeading
                            )
                    } header: {
                        Text("Event Description")
                    }
                    
                    // Invisible spacer so the content doesn't get cut off by the button
                    Section {
                        Color.clear.frame(height: 80).listRowBackground(Color.clear)
                    }
                }
                
                // --- 4. FLOATING PUBLISH BUTTON ---
                VStack {
                    Button(action: {
                        publishEvent()
                    }) {
                        HStack {
                            Text("Publish Event")
                            Image(systemName: "paperplane.fill")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 55)
                        .background(
                            LinearGradient(colors: [.blue, .purple], startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(15)
                        .shadow(color: .blue.opacity(0.3), radius: 10, x: 0, y: 5)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                    .disabled(title.isEmpty || location.isEmpty)
                    .opacity(title.isEmpty ? 0.6 : 1.0)
                }
                .background(
                    LinearGradient(colors: [Color(UIColor.systemGroupedBackground).opacity(0), Color(UIColor.systemGroupedBackground)], startPoint: .top, endPoint: .bottom)
                        .frame(height: 120)
                )
            }
            .navigationTitle("New Event")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
    
    func publishEvent() {
        let newEvent = Event(
            id: UUID().uuidString,
            title: title,
            description: description,
            date: date,
            location: location,
            organizer: organizer,
            genres: ["General"], // You can add a genre picker later!
            lineup: [],
            ticketsSold: 0,
            image: "music.note.house.fill"
        )
        
        withAnimation {
            vm.events.append(newEvent)
        }
        dismiss()
    }
}

#Preview {
    CreateEventView(vm: EventViewModel())
}

