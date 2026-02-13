import SwiftUI

struct SectionCard<Content: View>: View {
    let title: String
    var icon: String? = nil
    var showSeeAll: Bool = false
    var seeAllAction: (() -> Void)? = nil
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.accentTeal)
                }

                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)

                Spacer()

                if showSeeAll {
                    Button(action: { seeAllAction?() }) {
                        Text("See All")
                            .font(.subheadline)
                            .foregroundColor(.accentTeal)
                    }
                }
            }

            content
        }
        .cardStyle()
    }
}

struct InfoRow: View {
    let icon: String
    let title: String
    let value: String
    var valueColor: Color = .primary

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 14))
                .foregroundColor(.accentTeal)
                .frame(width: 24)

            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)

            Spacer()

            Text(value)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(valueColor)
        }
    }
}
