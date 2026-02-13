import SwiftUI

struct AIUpdateBanner: View {
    @EnvironmentObject var homeViewModel: HomeViewModel
    @State private var isExpanded = false

    var body: some View {
        VStack(spacing: 12) {
            // Main banner
            HStack(spacing: 14) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [.accentTeal, .accentTeal.opacity(0.6)]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 44, height: 44)

                    Image(systemName: "sparkles")
                        .font(.system(size: 20))
                        .foregroundColor(.white)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text("AI Updates")
                        .font(.headline)

                    Text("While you were away")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Spacer()

                Button(action: {
                    withAnimation(.spring(response: 0.3)) {
                        isExpanded.toggle()
                    }
                }) {
                    Image(systemName: isExpanded ? "chevron.up.circle.fill" : "chevron.down.circle.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.accentTeal)
                }
            }

            // Stats row (always visible)
            HStack(spacing: 0) {
                UpdateStat(
                    value: "\(homeViewModel.newLeadsContacted)",
                    label: "New Leads",
                    icon: "person.badge.plus"
                )

                Divider()
                    .frame(height: 30)

                UpdateStat(
                    value: "\(homeViewModel.activeConversations)",
                    label: "Active Chats",
                    icon: "message.fill"
                )

                Divider()
                    .frame(height: 30)

                UpdateStat(
                    value: "\(homeViewModel.callsTaken)",
                    label: "Calls Taken",
                    icon: "phone.fill"
                )
            }

            // Expanded details
            if isExpanded {
                VStack(alignment: .leading, spacing: 8) {
                    Divider()

                    Text("Summary")
                        .font(.subheadline)
                        .fontWeight(.semibold)

                    Text("Your AI assistant handled 3 new lead inquiries, maintained 5 ongoing conversations, and took 3 calls while you were away. Sarah Johnson is ready to make an offer on the Palm Beach villa - this requires your immediate attention.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.cardBackground)
                .shadow(color: Color.accentTeal.opacity(0.1), radius: 8, x: 0, y: 4)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.accentTeal.opacity(0.2), lineWidth: 1)
        )
    }
}

struct UpdateStat: View {
    let value: String
    let label: String
    let icon: String

    var body: some View {
        VStack(spacing: 4) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 12))
                    .foregroundColor(.accentTeal)
                Text(value)
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
            }
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}
