import SwiftUI

class LeadsViewModel: ObservableObject {
    @Published var leads: [Lead] = MockData.leads
    @Published var searchText: String = ""
    @Published var sortOption: SortOption = .scoreHighToLow
    @Published var selectedLead: Lead?

    enum SortOption: String, CaseIterable {
        case scoreHighToLow = "Score: High to Low"
        case scoreLowToHigh = "Score: Low to High"
        case mostRecent = "Most Recent"
        case oldest = "Oldest"

        var iconName: String {
            switch self {
            case .scoreHighToLow: return "arrow.down.circle"
            case .scoreLowToHigh: return "arrow.up.circle"
            case .mostRecent: return "clock"
            case .oldest: return "clock.arrow.circlepath"
            }
        }
    }

    var filteredLeads: [Lead] {
        var result = leads

        // Apply search filter
        if !searchText.isEmpty {
            result = result.filter { lead in
                lead.name.localizedCaseInsensitiveContains(searchText) ||
                lead.propertyInterest.localizedCaseInsensitiveContains(searchText) ||
                lead.email.localizedCaseInsensitiveContains(searchText)
            }
        }

        // Apply sort
        switch sortOption {
        case .scoreHighToLow:
            result.sort { $0.score > $1.score }
        case .scoreLowToHigh:
            result.sort { $0.score < $1.score }
        case .mostRecent:
            result.sort { $0.lastContactDate > $1.lastContactDate }
        case .oldest:
            result.sort { $0.lastContactDate < $1.lastContactDate }
        }

        return result
    }

    var hotLeads: [Lead] {
        leads.filter { $0.scoreCategory == .hot }.sorted { $0.score > $1.score }
    }

    var warmLeads: [Lead] {
        leads.filter { $0.scoreCategory == .warm }.sorted { $0.score > $1.score }
    }

    var coldLeads: [Lead] {
        leads.filter { $0.scoreCategory == .cold }.sorted { $0.score > $1.score }
    }

    func updateNotes(for leadId: UUID, notes: String) {
        if let index = leads.firstIndex(where: { $0.id == leadId }) {
            leads[index].notes = notes
        }
    }
}
