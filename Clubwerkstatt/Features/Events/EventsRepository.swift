//
//  EventsRepository.swift
//  Clubwerkstatt
//
//  Created by David Hoyer on 17.10.25.
//
// Features/Events/EventsRepository.swift
import Foundation

protocol EventsRepository {
    func fetchUpcoming() async throws -> [Event]
}

final class EventsRepositoryMock: EventsRepository {
    func fetchUpcoming() async throws -> [Event] {
        // Simulierter Netz-Delay
        try await Task.sleep(nanoseconds: 300_000_000)
        let df = ISO8601DateFormatter()
        return [
            Event(id: UUID(), title: "Wies’n Night", date: df.date(from: "2025-09-27T21:00:00Z")!, location: "Clubwerkstatt Schärding", teaser: "Tracht erwünscht – Specials!", DJ: "Test"),
            
            Event(id: UUID(), title: "Lederhosen Party", date: df.date(from: "2025-10-04T21:00:00Z")!, location: "Clubwerkstatt Schärding", teaser: "DJ Set • Shots • Aktionen", DJ: "Test"),
            
            Event(id: UUID(), title: "🍾 Flaschenparty", date: df.date(from: "2025-10-18T21:00:00Z")!, location: "Clubwerkstatt Schärding", teaser: "💥FLASCHEN PARTY ALERT!💥 Kauf 1 Flasche – bekomme 2! 😍🔥 Premium Drinks, fette Beats & jede Menge Spaß mit deinen Leuten", DJ: "Test"),
        ]
    }
}

