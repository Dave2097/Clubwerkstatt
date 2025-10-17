//
//  SettingsView.swift
//  Clubwerkstatt
//
//  Created by David Hoyer on 17.10.25.
//
import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Allgemein") {
                    Text("Version \(Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "-")")
                    Text("Build \(Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "-")")
                }
            }
            .navigationTitle("Einstellungen")
        }
    }
}

