//
//  Help Center.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//

import SwiftUI

struct HelpTopic: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let description: String
    let color: Color
}

struct HelpCenterView: View {
    @State private var searchText = ""
    
    // 1. Defined Categories for a Professional Structure
    let topics = [
        HelpTopic(title: "Getting Started", icon: "rocket.launch.fill", description: "Account setup, profile optimization, and basic navigation.", color: .blue),
        HelpTopic(title: "Ticket Buying", icon: "ticket.fill", description: "How to purchase, view, and manage your bought tickets.", color: .purple),
        HelpTopic(title: "Hosting Events", icon: "calendar.badge.plus", description: "Creating, editing, and publishing your first event.", color: .orange),
        HelpTopic(title: "Payments & Payouts", icon: "creditcard.fill", description: "Adding payment methods, view transaction history.", color: .green),
        HelpTopic(title: "Security", icon: "shield.righthalf.filled", description: "Password resets, multi-factor authentication, and data privacy.", color: .red)
    ]
    
    // 2. Filter logic for the search bar
    var filteredTopics: [HelpTopic] {
        if searchText.isEmpty {
            return topics
        } else {
            return topics.filter { $0.title.localizedCaseInsensitiveContains(searchText) || $0.description.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Color(UIColor.systemGroupedBackground).ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 25) {
                    
                    // --- 3. PROMINENT HEADER ---
                    VStack(alignment: .leading, spacing: 8) {
                        Text("EventFlow Support")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.primary)
                        Text("Search our knowledge base or browse a category below.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal)
                    .padding(.top, 20)
                    
                    // --- 4. TOP FAQ SECTION ---
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Top Questions")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        FAQRow(question: "I lost my ticket QR code")
                        FAQRow(question: "How do I become an Organizer?")
                        FAQRow(question: "Payout schedule for Vendors")
                    }
                    
                    Divider().padding(.horizontal)

                    // --- 5. CATEGORY CARDS (LazyGrid) ---
                    VStack(alignment: .leading, spacing: 15) {
                        Text("Browse by Category")
                            .font(.headline)
                        
                        // Using a grid creates that professional "portal" look
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                            ForEach(filteredTopics) { topic in
                                HelpCategoryCard(topic: topic)
                            }
                        }
                    }
                    .padding(.horizontal)
                    
                    // Invisible spacer so the content doesn't get cut off by the button
                    Spacer(minLength: 120)
                }
            }
            // Forces the search bar to stay visible at the top
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search Help Articles...")
            
            // --- 6. FLOATING CONTACT FOOTER ---
            VStack {
                Divider()
                HStack {
                    VStack(alignment: .leading) {
                        Text("Still Need Help?")
                            .font(.headline)
                        Text("Our support team is available 24/7.")
                            .font(.caption).foregroundColor(.secondary)
                    }
                    Spacer()
                    Button(action: { /* Open Chat Logic */ }) {
                        HStack {
                            Text("Contact Us")
                            Image(systemName: "bubble.left.and.bubble.right.fill")
                        }
                        .font(.subheadline).bold()
                        .padding(.horizontal, 15)
                        .padding(.vertical, 10)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .shadow(color: .blue.opacity(0.3), radius: 5, y: 3)
                    }
                }
                .padding(.horizontal, 25)
                .padding(.top, 15)
                .padding(.bottom, 30)
                .background(.ultraThinMaterial)
            }
        }
    }
}

// MARK: - Reusable Professional Components

struct FAQRow: View {
    let question: String
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass.circle.fill")
                .foregroundColor(.blue.opacity(0.6))
            Text(question)
                .font(.subheadline)
                .foregroundColor(.primary)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption).foregroundColor(.gray)
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

struct HelpCategoryCard: View {
    let topic: HelpTopic
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack(alignment: .center) {
                Circle()
                    .fill(topic.color.opacity(0.1))
                    .frame(width: 50, height: 50)
                Image(systemName: topic.icon)
                    .font(.title3)
                    .foregroundColor(topic.color)
            }
            
            Text(topic.title)
                .font(.subheadline).bold()
                .foregroundColor(.primary)
            
            Text(topic.description)
                .font(.system(size: 11))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.leading)
                .lineLimit(3)
            
            Spacer(minLength: 0) // Pushes content up
        }
        .padding(15)
        .frame(height: 160, alignment: .top) // Consistent height for the grid
        .frame(maxWidth: .infinity)
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(15)
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}
