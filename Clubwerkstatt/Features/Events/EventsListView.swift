//
//  EventsListView.swift
//  Clubwerkstatt
//
//  Created by David Hoyer on 17.10.25.
//
// Features/Events/EventsListView.swift
import SwiftUI

struct EventsListView: View {
    @StateObject private var vm = EventsViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if vm.isLoading {
                    ProgressView("Laden…")
                } else if let err = vm.error {
                    VStack(spacing: 8) {
                        Text("Fehler: \(err)").foregroundStyle(.red)
                        Button("Nochmal laden") { Task { await vm.load() } }
                    }
                } else {
                    List(vm.items) { e in
                        NavigationLink(value: e.id) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(e.title).font(.headline)
                                Text(e.location).font(.subheadline)
                                Text(e.date.formatted(date: .abbreviated, time: .shortened))
                                    .font(.footnote).foregroundStyle(.secondary)
                                if let t = e.teaser { Text(t).font(.footnote) }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
            }
            .navigationTitle("Events")
        }
        .task { await vm.load() }
    }
}
