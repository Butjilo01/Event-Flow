//
//  Terms Of Service.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//

import SwiftUI

struct TermsOfServiceView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // --- Header ---
                VStack(alignment: .leading, spacing: 8) {
                    Text("Terms of Service")
                        .font(.largeTitle).bold()
                    Text("Last Updated: April 2026")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding(.bottom, 10)
                
                Divider()
                
                // --- Sections ---
                Group {
                    TermsSection(title: "1. Acceptance of Terms",
                                 content: "By accessing EventFlow, you agree to be bound by these terms. If you are a Premium Vendor, additional commercial terms apply regarding inventory management via MarketMate.")
                    
                    TermsSection(title: "2. User Responsibilities",
                                 content: "Users are responsible for maintaining the security of their account and all activities that occur under the account. Organizers must provide accurate event information.")
                    
                    TermsSection(title: "3. Ticket Purchases",
                                 content: "All ticket sales are final unless the event is cancelled by the organizer. EventFlow acts as a facilitator and is not liable for event quality or changes.")
                }
                
                // --- Footer ---
                Text("If you have questions about these terms, please contact support in the Help Center.")
                    .font(.footnote)
                    .foregroundColor(.secondary)
                    .padding(.top, 20)
            }
            .padding()
        }
        .navigationTitle("Legal")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// A small helper component to keep the code clean
struct TermsSection: View {
    let title: String
    let content: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(.primary)
            Text(content)
                .font(.body)
                .foregroundColor(.secondary)
                .lineSpacing(4)
        }
    }
}
