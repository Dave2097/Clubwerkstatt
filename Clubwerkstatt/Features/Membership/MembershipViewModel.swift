//
//  MembershipViewModel.swift
//  Clubwerkstatt
//
//  Created by David Hoyer on 17.10.25.
//
// Features/Membership/MembershipViewModel.swift
import Foundation

@MainActor
final class MembershipViewModel: ObservableObject {
    @Published var member: Member?
    @Published var isLoading = false
    @Published var error: String?

    private let repository: MembershipRepository

    init(repository: MembershipRepository = MembershipRepositoryMock()) {
        self.repository = repository
    }

    func load() async {
        guard !isLoading else { return }

        isLoading = true
        error = nil

        do {
            member = try await repository.fetchProfile()
        } catch {
            self.error = error.localizedDescription
        }

        isLoading = false
    }
}
