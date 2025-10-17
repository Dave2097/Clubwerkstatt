//
//  App.swift
//  Clubwerkstatt
//
//  Created by David Hoyer on 17.10.25.
//
import SwiftUI
import Foundation

@main
struct ClubwerkstattApp: App {
    init() {
        // Lies die URL aus Info.plist (Key: API_BASE_URL → Value: $(API_BASE_URL))
        let api = Bundle.main.object(forInfoDictionaryKey: "API_BASE_URL") as? String ?? "?"
        print("[ENV] API_BASE_URL = \(api)")

        #if DEV
        print("[ENV] DEV Build")
        #elseif STAGING
        print("[ENV] STAGING Build")
        #else
        print("[ENV] PROD Build")
        #endif
    }

    var body: some Scene {
        WindowGroup {
            RootView() // oder MainTabView()
        }
    }
}
