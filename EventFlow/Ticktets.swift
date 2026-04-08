//
//  Ticktets.swift
//  EventFlow
//
//  Created by admin on 4/8/26.
//
import SwiftUI

struct MyTicketsView: View {
    @ObservedObject var vm: EventViewModel
    let qrGen = QRCodeGenerator()

    var body: some View {
        NavigationStack {
            ZStack {
                Color(UIColor.systemGroupedBackground).ignoresSafeArea()
                
                if vm.userTickets.isEmpty {
                    ContentUnavailableView("No Tickets Yet", systemImage: "ticket", description: Text("Once you buy a ticket, it will appear here."))
                } else {
                    ScrollView {
                        VStack(spacing: 25) {
                            ForEach(vm.userTickets) { ticket in
                                TicketCard(ticket: ticket, qrGen: qrGen)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("My Wallet")
        }
    }
}

// MARK: - Ticket Card UI Component
struct TicketCard: View {
    let ticket: Ticket
    let qrGen: QRCodeGenerator
    
    var body: some View {
        VStack(spacing: 0) {
            // Upper Part: Event Info
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("EVENT TICKET")
                        .font(.caption).bold()
                        .foregroundColor(.blue)
                    Spacer()
                    Image(systemName: "bolt.fill")
                        .foregroundColor(.orange)
                }
                
                Text(ticket.eventId) // This would be the Event Title in a real app
                    .font(.title2).bold()
                
                HStack {
                    Label("Harare", systemImage: "mappin")
                    Spacer()
                    Label("Standard", systemImage: "star.fill")
                }
                .font(.caption)
                .foregroundColor(.secondary)
            }
            .padding(25)
            .background(Color(.secondarySystemGroupedBackground))
            
            // The "Tear-off" Divider
            TicketDivider()
                .background(Color(.secondarySystemGroupedBackground))
            
            // Lower Part: QR Code
            VStack(spacing: 15) {
                Image(uiImage: qrGen.generateQRCode(from: ticket.qrCodeData))
                    .resizable()
                    .interpolation(.none) // Keeps the QR pixels sharp
                    .scaledToFit()
                    .frame(width: 160, height: 160)
                    .padding(10)
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(radius: 2)
                
                Text(ticket.qrCodeData.uppercased())
                    .font(.system(.caption, design: .monospaced))
                    .foregroundColor(.secondary)
                
                Text("Scan at the entrance of the venue")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.gray)
            }
            .padding(25)
            .frame(maxWidth: .infinity)
            .background(Color(.secondarySystemGroupedBackground))
        }
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.1), radius: 10, y: 5)
    }
}

// MARK: - Custom Shapes for the "Ticket Look"
struct TicketDivider: View {
    var body: some View {
        HStack {
            Circle()
                .frame(width: 20, height: 20)
                .offset(x: -10)
            
            Line()
                .stroke(style: StrokeStyle(lineWidth: 1, dash: [5]))
                .frame(height: 1)
                .opacity(0.3)
            
            Circle()
                .frame(width: 20, height: 20)
                .offset(x: 10)
        }
        .foregroundColor(Color(UIColor.systemGroupedBackground))
    }
}

struct Line: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: 0))
        path.addLine(to: CGPoint(x: rect.width, y: 0))
        return path
    }
}
#Preview {
    // 1. Setup a ViewModel with a sample ticket
    let previewVM = EventViewModel()
    previewVM.userTickets = [
        Ticket(
            id: "TICK-8829",
            eventId: "Ludosoul & Friends",
            userId: "user_1",
            qrCodeData: "EVT-LUDO-2026-X99"
        )
    ]
    
    // 2. Return the view with the navigation title visible
    return MyTicketsView(vm: previewVM)
}

