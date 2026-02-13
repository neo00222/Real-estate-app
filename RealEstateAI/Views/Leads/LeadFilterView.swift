import SwiftUI

struct LeadFilterView: View {
    @EnvironmentObject var leadsViewModel: LeadsViewModel
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section("Sort By") {
                    ForEach(LeadsViewModel.SortOption.allCases, id: \.self) { option in
                        Button(action: {
                            leadsViewModel.sortOption = option
                            dismiss()
                        }) {
                            HStack {
                                Image(systemName: option.iconName)
                                    .foregroundColor(.accentTeal)
                                    .frame(width: 24)

                                Text(option.rawValue)
                                    .foregroundColor(.primary)

                                Spacer()

                                if leadsViewModel.sortOption == option {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(.accentTeal)
                                        .fontWeight(.semibold)
                                }
                            }
                        }
                    }
                }

                Section("Lead Categories") {
                    HStack {
                        Circle()
                            .fill(Color.scoreGreen)
                            .frame(width: 10, height: 10)
                        Text("Hot Leads (70-100)")
                        Spacer()
                        Text("\(leadsViewModel.hotLeads.count)")
                            .foregroundColor(.secondary)
                    }

                    HStack {
                        Circle()
                            .fill(Color.scoreAmber)
                            .frame(width: 10, height: 10)
                        Text("Warm Leads (40-69)")
                        Spacer()
                        Text("\(leadsViewModel.warmLeads.count)")
                            .foregroundColor(.secondary)
                    }

                    HStack {
                        Circle()
                            .fill(Color.scoreRed)
                            .frame(width: 10, height: 10)
                        Text("Cold Leads (1-39)")
                        Spacer()
                        Text("\(leadsViewModel.coldLeads.count)")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Filter Leads")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundColor(.accentTeal)
                }
            }
        }
    }
}
