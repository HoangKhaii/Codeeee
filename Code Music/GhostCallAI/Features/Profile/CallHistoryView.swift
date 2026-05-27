import SwiftUI

struct CallHistoryView: View {
    @EnvironmentObject var appState: AppState
    @State private var filter: HistoryFilter = .all

    private var filteredLogs: [CallLog] {
        switch filter {
        case .all: return appState.callLogs
        case .called: return appState.callLogs.filter { $0.status == .answered }
        case .ended: return appState.callLogs.filter { $0.status == .ended || $0.status == .declined }
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                ForEach(HistoryFilter.allCases, id: \.self) { tab in
                    Button {
                        filter = tab
                    } label: {
                        Text(tab.rawValue)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(filter == tab ? .white : GhostTheme.textSecondary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(filter == tab ? GhostTheme.pink.opacity(0.35) : Color.clear)
                            .clipShape(Capsule())
                    }
                }
            }
            .padding()

            if filteredLogs.isEmpty {
                Spacer()
                Text("Chưa có lịch sử")
                    .foregroundStyle(GhostTheme.textSecondary)
                Spacer()
            } else {
                List(filteredLogs) { log in
                    HStack(spacing: 14) {
                        NeonHeartAvatar(size: 48, systemIcon: "heart.fill")
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Luna")
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(.white)
                            Text("\(log.dateFormatted) · \(log.timeFormatted)")
                                .font(.caption)
                                .foregroundStyle(GhostTheme.textSecondary)
                        }
                        Spacer()
                        VStack(alignment: .trailing, spacing: 4) {
                            Image(systemName: log.status.icon)
                                .foregroundStyle(statusColor(log.status))
                            Text(log.subtitle)
                                .font(.caption2)
                                .foregroundStyle(GhostTheme.textSecondary)
                        }
                    }
                    .listRowBackground(GhostTheme.card.opacity(0.5))
                }
                .scrollContentBackground(.hidden)
            }
        }
        .ghostBackground()
        .navigationTitle("Lịch sử cuộc gọi")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func statusColor(_ status: CallStatus) -> Color {
        switch status {
        case .answered: return GhostTheme.acceptGreen
        case .declined, .ended: return GhostTheme.declineRed
        case .missed: return .orange
        }
    }
}
