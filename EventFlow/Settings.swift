//
//  Settings.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//
import SwiftUI

struct SettingsView: View {
    @AppStorage("isOrganizerMode") private var isOrganizerMode = false
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true
    @State private var emailMarketing = false
    
    var body: some View {
        NavigationStack {
            List {
                // MARK: --- PROFILE SECTION ---
                Section {
                    NavigationLink(destination: VendorProfileView()) {
                        HStack(spacing: 15) {
                            Circle()
                                .fill(LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                                .frame(width: 60, height: 60)
                                .overlay(Text("BD").font(.title3).bold().foregroundColor(.white))
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Butjilo Dube")
                                    .font(.headline)
                                Text("Premium Vendor")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                }

                // MARK: --- ACCOUNT ROLE SECTION ---
                Section(header: Text("Account Mode"), footer: Text("Switch to Organizer Mode to create events and view ticket analytics.")) {
                    Toggle(isOn: $isOrganizerMode) {
                        Label {
                            Text("Organizer Mode")
                        } icon: {
                            Image(systemName: "briefcase.fill")
                                .foregroundStyle(.white)
                                .padding(6)
                                .background(Color.orange)
                                .cornerRadius(6)
                        }
                    }
                    .tint(.orange)
                }

                // MARK: --- PREFERENCES ---
                Section(header: Text("Preferences")) {
                    Toggle(isOn: $notificationsEnabled) {
                        Label {
                            Text("Push Notifications")
                        } icon: {
                            Image(systemName: "bell.fill")
                                .foregroundStyle(.white)
                                .padding(6)
                                .background(Color.red)
                                .cornerRadius(6)
                        }
                    }
                    
                    NavigationLink(destination: PaymentMethodsView()) {
                        Label {
                            Text("Payment Methods")
                        } icon: {
                            Image(systemName: "creditcard.fill")
                                .foregroundStyle(.white)
                                .padding(6)
                                .background(Color.blue)
                                .cornerRadius(6)
                        }
                    }
                }

                // MARK: --- SUPPORT ---
                Section(header: Text("Support")) {
                    NavigationLink(destination: HelpCenterView()) {
                        Label("Help Center", systemImage: "questionmark.circle")
                    }
                    NavigationLink(destination: TermsOfServiceView()) {
                        Label("Terms of Service", systemImage: "doc.text")
                    }
                }
                
                // MARK: --- LOGOUT ---
                Section {
                    Button(role: .destructive, action: { /* Logout Logic */ }) {
                        HStack {
                            Spacer()
                            Text("Log Out")
                            Spacer()
                        }
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}
#Preview {
    SettingsView()
}
