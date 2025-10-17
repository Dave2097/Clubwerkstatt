//
//  MembershipModels.swift
//  Clubwerkstatt
//
//  Created by OpenAI on 17.10.25.
//

import Foundation

struct Member: Decodable {
    enum Status: String, Decodable {
        case standard
        case premium
        case vip

        var displayName: String {
            switch self {
            case .standard: return "Standard"
            case .premium: return "Premium"
            case .vip: return "VIP"
            }
        }
    }

    let id: UUID
    let memberNumber: String
    let name: String
    let birthDate: Date
    let status: Status
    let accountBalance: Double
}
