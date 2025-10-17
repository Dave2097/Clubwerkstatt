//
//  MainTabView.swift
//  Clubwerkstatt
//
//  Created by David Hoyer on 17.10.25.
//
import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            EventsListView()
                .tabItem { Label("Events", systemImage: "calendar") }

            MembershipView()
                .tabItem { Label("Mitgliedschaft", systemImage: "person.crop.circle") }

            SettingsView()
                .tabItem { Label("Einstellungen", systemImage: "gear") }
        }
    }
}
