import SwiftUI

struct ScoreBadge: View {
    let score: Int
    var size: BadgeSize = .medium

    enum BadgeSize {
        case small, medium, large

        var fontSize: CGFloat {
            switch self {
            case .small: return 12
            case .medium: return 16
            case .large: return 28
            }
        }

        var padding: CGFloat {
            switch self {
            case .small: return 6
            case .medium: return 10
            case .large: return 16
            }
        }

        var circleSize: CGFloat {
            switch self {
            case .small: return 32
            case .medium: return 44
            case .large: return 80
            }
        }
    }

    private var scoreColor: Color {
        Color.scoreColor(for: score)
    }

    var body: some View {
        ZStack {
            Circle()
                .fill(scoreColor.opacity(0.15))
                .frame(width: size.circleSize, height: size.circleSize)

            Circle()
                .stroke(scoreColor, lineWidth: size == .large ? 3 : 2)
                .frame(width: size.circleSize, height: size.circleSize)

            Text("\(score)")
                .font(.system(size: size.fontSize, weight: .bold, design: .rounded))
                .foregroundColor(scoreColor)
        }
    }
}

struct ScoreBar: View {
    let score: Int

    private var scoreColor: Color {
        Color.scoreColor(for: score)
    }

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.gray.opacity(0.2))
                    .frame(height: 8)

                RoundedRectangle(cornerRadius: 4)
                    .fill(scoreColor)
                    .frame(width: geometry.size.width * CGFloat(score) / 100.0, height: 8)
            }
        }
        .frame(height: 8)
    }
}
