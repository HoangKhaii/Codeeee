import Foundation

final class ScheduleService {
    static let shared = ScheduleService()
    private let key = "ghost_call_schedule"

    func saveSchedule(at date: Date, repeatDaily: Bool) -> CallSchedule {
        let schedule = CallSchedule(id: UUID().uuidString, scheduledAt: date, repeatDaily: repeatDaily)
        if let data = try? JSONEncoder().encode(schedule) {
            UserDefaults.standard.set(data, forKey: key)
        }
        return schedule
    }

    func loadSchedule() -> CallSchedule? {
        guard let data = UserDefaults.standard.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(CallSchedule.self, from: data)
    }
}
