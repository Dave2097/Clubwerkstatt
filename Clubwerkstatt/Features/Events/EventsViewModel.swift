//
//  EventsViewModel.swift
//  Clubwerkstatt
//
//  Created by David Hoyer on 17.10.25.
//
// Features/Events/EventsViewModel.swift
import Foundation
import Combine
@MainActor
final class EventsViewModel: ObservableObject {
    @Published var items: [Event] = []
    @Published var isLoading = false
    @Published var error: String?

    private let repo: EventsRepository
    init(repo: EventsRepository = EventsRepositoryMock()) { self.repo = repo }

    func load() async {
        isLoading = true; error = nil
        do {
            items = try await repo.fetchUpcoming()
        } catch {
            self.error = error.localizedDescription
        }
        isLoading = false
    }
}

