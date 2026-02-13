import SwiftUI

struct LeadRowView: View {
    let lead: Lead

    var body: some View {
        HStack(spacing: 14) {
            // Avatar
            ZStack {
                Circle()
                    .fill(Color.scoreColor(for: lead.score).opacity(0.15))
                    .frame(width: 50, height: 50)

                Text(lead.avatarInitials)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color.scoreColor(for: lead.score))
            }

            // Lead info
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(lead.name)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)

                    Spacer()

                    Text(lead.timeAgoString)
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }

                Text(lead.propertyInterest)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)

                HStack(spacing: 8) {
                    // Source badge
                    HStack(spacing: 3) {
                        Image(systemName: lead.source.iconName)
                            .font(.system(size: 9))
                        Text(lead.source.rawValue)
                            .font(.caption2)
                    }
                    .foregroundColor(.accentTeal)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(Color.accentTeal.opacity(0.1))
                    .cornerRadius(4)

                    // Score category
                    Text(lead.scoreCategory.rawValue)
                        .font(.caption2)
                        .fontWeight(.medium)
                        .foregroundColor(Color.scoreColor(for: lead.score))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.scoreColor(for: lead.score).opacity(0.1))
                        .cornerRadius(4)
                }
            }

            // Score badge
            ScoreBadge(score: lead.score, size: .medium)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.04), radius: 4, x: 0, y: 2)
    }
}
