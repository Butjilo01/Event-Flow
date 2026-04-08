//
//  Payment Methods.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//

import SwiftUI

struct PaymentMethodsView: View {
    var body: some View {
        List {
            Section {
                HStack {
                    Image(systemName: "creditcard.and.123")
                        .foregroundColor(.blue)
                    Text("Visa ending in 4242")
                    Spacer()
                    Text("Default").font(.caption).foregroundColor(.secondary)
                }
            } header: {
                Text("Saved Cards")
            }
            
            Button("Add New Method") { }
        }
        .navigationTitle("Payments")
    }
}
