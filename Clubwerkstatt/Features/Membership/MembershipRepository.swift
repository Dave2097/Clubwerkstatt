//
//  MembershipRepository.swift
//  Clubwerkstatt
//
//  Created by David Hoyer on 17.10.25.
//
// Features/Membership/MembershipRepository.swift
import Foundation

protocol MembershipRepository {
    func fetchProfile() async throws -> Member
}

struct MembershipRepositoryMock: MembershipRepository {
    func fetchProfile() async throws -> Member {
        try await Task.sleep(nanoseconds: 200_000_000)
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withFullDate]
        return Member(
            id: UUID(uuidString: "C0B2E9B2-3F8C-4CC4-A08B-0E9BFE833F76")!,
            memberNumber: "VIP-00012345",
            name: "Sofia Bauer",
            birthDate: formatter.date(from: "1998-06-18")!,
            status: .vip,
            accountBalance: 47.50
        )
    }
}
