import SwiftUI

struct LeadsListView: View {
    @EnvironmentObject var leadsViewModel: LeadsViewModel
    @State private var showFilter = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Search and filter bar
                VStack(spacing: 10) {
                    SearchBar(text: $leadsViewModel.searchText, placeholder: "Search leads...")

                    // Filter chips
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(LeadsViewModel.SortOption.allCases, id: \.self) { option in
                                FilterChip(
                                    title: option.rawValue,
                                    icon: option.iconName,
                                    isSelected: leadsViewModel.sortOption == option
                                ) {
                                    withAnimation(.easeInOut(duration: 0.2)) {
                                        leadsViewModel.sortOption = option
                                    }
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.vertical, 8)
                .background(Color(.systemBackground))

                // Lead count
                HStack {
                    Text("\(leadsViewModel.filteredLeads.count) leads")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.vertical, 6)

                // Leads list
                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(leadsViewModel.filteredLeads) { lead in
                            NavigationLink(destination: LeadProfileView(lead: lead)) {
                                LeadRowView(lead: lead)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 16)
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Leads")
        }
    }
}

struct FilterChip: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 11))
                Text(title)
                    .font(.caption)
                    .fontWeight(.medium)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background(isSelected ? Color.accentTeal : Color(.systemGray6))
            .foregroundColor(isSelected ? .white : .primary)
            .cornerRadius(20)
        }
    }
}
