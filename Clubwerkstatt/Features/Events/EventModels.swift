//
//  EventModels.swift
//  Clubwerkstatt
//
//  Created by David Hoyer on 17.10.25.
//
// Features/Events/EventModels.swift
import Foundation

struct Event: Identifiable, Decodable {
    let id: UUID
    let title: String
    let date: Date
    let location: String
    let teaser: String?
    let DJ: String
}
