//
//  Vendor Profile.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//
import SwiftUI

struct VendorProfileView: View {
    var body: some View {
        List {
            Section(header: Text("Business Info")) {
                LabeledContent("Business Name", value: "Butjilo Dube Premium")
                LabeledContent("Member Since", value: "2024")
                LabeledContent("Location", value: "Victoria Falls, ZW")
            }
            
            Section(header: Text("Contact Details")) {
                LabeledContent("Email", value: "butjilo@example.com")
                LabeledContent("Phone", value: "+263 77 000 0000")
            }
        }
        .navigationTitle("Vendor Info")
    }
}
