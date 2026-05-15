import SwiftUI

struct TeamRowView: View {
    let team: NBATeam
    let isFeatured: Bool

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(Color.white.opacity(0.45))
                    .overlay {
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .stroke(Color.white.opacity(0.65), lineWidth: 1)
                    }

                Image(team.logoImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 78, height: 78)
            }
            .frame(width: 92, height: 92)

            VStack(alignment: .leading, spacing: 8) {
                if isFeatured {
                    Text("FEATURED")
                        .font(.caption.weight(.bold))
                        .tracking(1.6)
                        .foregroundStyle(Color(red: 0.69, green: 0.48, blue: 0.10))
                }

                Text(team.englishName)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(.primary)
                    .lineLimit(2)

                Text(team.chineseName)
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.trailing, 38)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            isFeatured
                                ? Color(red: 1.0, green: 0.99, blue: 0.95)
                                : Color(.systemBackground),
                            isFeatured
                                ? Color(red: 1.0, green: 0.95, blue: 0.86)
                                : Color(red: 0.97, green: 0.98, blue: 1.0)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .overlay {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(Color.black.opacity(0.05), lineWidth: 1)
        }
        .shadow(color: Color.black.opacity(0.05), radius: 14, x: 0, y: 8)
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    TeamRowView(team: sampleTeams[0], isFeatured: true)
        .padding()
}
