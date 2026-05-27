import SwiftUI

struct ScheduleCallView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) private var dismiss
    @State private var selectedDate = Date()
    @State private var selectedHour = 20
    @State private var selectedMinute = 30
    @State private var repeatDaily = false

    private var dateOptions: [Date] {
        (0..<7).compactMap { Calendar.current.date(byAdding: .day, value: $0, to: Date()) }
    }

    var body: some View {
        ZStack {
            GhostTheme.background.ignoresSafeArea()
            VStack(spacing: 24) {
                HStack {
                    Button { dismiss() } label: {
                        Image(systemName: "chevron.left")
                            .foregroundStyle(.white)
                    }
                    Spacer()
                    Text("Đặt lịch gọi")
                        .font(.headline)
                        .foregroundStyle(.white)
                    Spacer()
                    Color.clear.frame(width: 24)
                }
                .padding(.horizontal)

                Text("Chọn thời gian Luna gọi cho bạn")
                    .font(.subheadline)
                    .foregroundStyle(GhostTheme.textSecondary)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(dateOptions, id: \.self) { date in
                            dateChip(date)
                        }
                    }
                    .padding(.horizontal, 20)
                }

                HStack(spacing: 0) {
                    Picker("Giờ", selection: $selectedHour) {
                        ForEach(0..<24, id: \.self) { Text(String(format: "%02d", $0)) }
                    }
                    .pickerStyle(.wheel)
                    Text(":")
                        .font(.title.bold())
                        .foregroundStyle(GhostTheme.pink)
                    Picker("Phút", selection: $selectedMinute) {
                        ForEach(0..<60, id: \.self) { Text(String(format: "%02d", $0)) }
                    }
                    .pickerStyle(.wheel)
                }
                .frame(height: 180)
                .colorScheme(.dark)

                Toggle("Lặp lại hàng ngày", isOn: $repeatDaily)
                    .tint(GhostTheme.pink)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 24)

                Spacer()

                GradientButton(title: "Xác nhận") {
                    var comps = Calendar.current.dateComponents([.year, .month, .day], from: selectedDate)
                    comps.hour = selectedHour
                    comps.minute = selectedMinute
                    if let final = Calendar.current.date(from: comps) {
                        let scheduled = final > Date() ? final : Calendar.current.date(byAdding: .day, value: 1, to: final) ?? final
                        appState.saveSchedule(at: scheduled, repeatDaily: repeatDaily)
                        dismiss()
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 32)
            }
            .padding(.top, 16)
        }
    }

    private func dateChip(_ date: Date) -> some View {
        let isSelected = Calendar.current.isDate(date, inSameDayAs: selectedDate)
        let f = DateFormatter()
        f.locale = Locale(identifier: "vi_VN")
        f.dateFormat = "E\ndd/MM"
        let parts = f.string(from: date).split(separator: "\n")

        return Button { selectedDate = date } label: {
            VStack(spacing: 6) {
                Text(String(parts.first ?? ""))
                    .font(.caption.weight(.bold))
                Text(String(parts.last ?? ""))
                    .font(.caption2)
            }
            .foregroundStyle(isSelected ? .white : GhostTheme.textSecondary)
            .frame(width: 64, height: 64)
            .background(isSelected ? AnyShapeStyle(GhostTheme.primaryGradient) : AnyShapeStyle(GhostTheme.card))
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }
}
