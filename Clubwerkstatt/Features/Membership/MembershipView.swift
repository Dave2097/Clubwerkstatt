//
//  MembershipView.swift
//  Clubwerkstatt
//
//  Created by David Hoyer on 17.10.25.
//
// Features/Membership/MembershipView.swift
import SwiftUI
import CoreImage.CIFilterBuiltins

struct MembershipView: View {
    @StateObject private var viewModel = MembershipViewModel()
    private let context = CIContext()
    private let filter = CIFilter.qrCodeGenerator()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Laden…")
                } else if let error = viewModel.error {
                    VStack(spacing: 12) {
                        Image(systemName: "exclamationmark.triangle").font(.largeTitle)
                        Text("Etwas ist schief gelaufen\n\(error)")
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.secondary)
                        Button("Erneut versuchen") { Task { await viewModel.load() } }
                    }
                    .padding(.horizontal)
                } else if let member = viewModel.member {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 24) {
                            membershipCard(for: member)
                            balanceCard(for: member)
                            Spacer(minLength: 0)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                    }
                } else {
                    EmptyView()
                }
            }
            .navigationTitle("Mitgliedschaft")
        }
        .task { await viewModel.load() }
    }

    private func membershipCard(for member: Member) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top, spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    statusBadge(for: member.status)
                    Text(member.name)
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(.white)
                    Text(member.birthDate, format: .dateTime.day().month(.wide).year())
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))
                }
                Spacer()
                qrImage(from: "clubwerkstatt://member/\(member.memberNumber)")
                    .resizable()
                    .interpolation(.none)
                    .scaledToFit()
                    .frame(width: 130, height: 130)
                    .padding(12)
                    .background(.ultraThinMaterial.opacity(0.3))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            }

            Divider().overlay(Color.white.opacity(0.3))

            VStack(alignment: .leading, spacing: 12) {
                membershipInfoRow(icon: "person.text.rectangle", title: "Mitglieds-ID", value: member.memberNumber)
                membershipInfoRow(icon: "person.fill.checkmark", title: "Status", value: member.status.displayName)
                membershipInfoRow(icon: "calendar", title: "Geburtsdatum", value: member.birthDate.formatted(date: .long, time: .omitted))
            }
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(LinearGradient(colors: [Color.indigo, Color.blue], startPoint: .topLeading, endPoint: .bottomTrailing))
        )
        .shadow(color: .indigo.opacity(0.25), radius: 12, x: 0, y: 8)
    }

    private func balanceCard(for member: Member) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Guthaben", systemImage: "creditcard")
                .font(.headline)
            Text(member.accountBalance, format: .currency(code: "EUR"))
                .font(.system(size: 36, weight: .bold, design: .rounded))
            Text("Nutze dein Guthaben bequem für Getränke und Eintritte im Club.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color(.systemGray6))
        )
    }

    private func membershipInfoRow(icon: String, title: String, value: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(.white.opacity(0.8))
                .frame(width: 20)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
                Text(value)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
            }
        }
    }

    private func statusBadge(for status: Member.Status) -> some View {
        Text(status.displayName.uppercased())
            .font(.caption.bold())
            .padding(.vertical, 6)
            .padding(.horizontal, 12)
            .background(status.color.opacity(0.25))
            .foregroundStyle(.white)
            .clipShape(Capsule())
    }

    private func qrImage(from string: String) -> Image {
        let data = Data(string.utf8)
        filter.setValue(data, forKey: "inputMessage")
        let transform = CGAffineTransform(scaleX: 6, y: 6)
        if let output = filter.outputImage?.transformed(by: transform),
           let cg = context.createCGImage(output, from: output.extent) {
            return Image(decorative: cg, scale: 1.0, orientation: .up)
        }
        return Image(systemName: "xmark.circle")
    }
}

private extension Member.Status {
    var color: Color {
        switch self {
        case .standard: return .white
        case .premium: return .yellow
        case .vip: return .orange
        }
    }
}
