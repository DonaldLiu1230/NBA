import SwiftUI

struct TeamDetailView: View {
    let team: NBATeam
    @Binding var featuredTeamNames: [String]

    private var supplementalInfo: TeamSupplementalInfo {
        teamSupplementalInfo[team.englishName] ??
            TeamSupplementalInfo(
                championships: "0",
                featuredPlayers: [],
                recentSummary: "目前尚未補充近年戰績摘要。"
            )
    }

    private var infoItems: [(String, String)] {
        [
            ("城市", team.city),
            ("分區", team.conference),
            ("分組", team.division),
            ("主場球館", team.arena)
        ]
    }

    private var teamTint: Color {
        team.conference.contains("Eastern")
            ? Color(red: 0.28, green: 0.53, blue: 0.91)
            : Color(red: 0.88, green: 0.40, blue: 0.38)
    }

    private var seasonHighlights: [String] {
        supplementalInfo.recentSummary
            .components(separatedBy: "\n")
            .map { String($0).trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { $0.isEmpty == false }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                heroSection

                detailCard(title: "球隊資訊") {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(infoItems, id: \.0) { item in
                            detailInfoChip(label: item.0, value: item.1)
                        }
                    }
                }

                detailCard(title: "球隊概覽") {
                    VStack(alignment: .leading, spacing: 14) {
                        statHighlight(title: "總冠軍次數", value: supplementalInfo.championships)

                        infoBlock(title: "當家球星") {
                            VStack(alignment: .leading, spacing: 10) {
                                ForEach(supplementalInfo.featuredPlayers, id: \.self) { player in
                                    HStack(spacing: 10) {
                                        Circle()
                                            .fill(teamTint.opacity(0.85))
                                            .frame(width: 7, height: 7)

                                        Text(player)
                                            .font(.body)
                                            .foregroundStyle(.primary)
                                    }
                                }
                            }
                        }

                        infoBlock(title: "近期戰績") {
                            VStack(alignment: .leading, spacing: 10) {
                                ForEach(seasonHighlights, id: \.self) { item in
                                    HStack(alignment: .top, spacing: 10) {
                                        Image(systemName: "checkmark.circle.fill")
                                            .font(.footnote)
                                            .foregroundStyle(teamTint)
                                            .padding(.top, 3)

                                        Text(item)
                                            .font(.body)
                                            .foregroundStyle(.primary)
                                    }
                                }
                            }
                        }
                    }
                }

                detailCard(title: "球隊介紹") {
                    Text(team.description)
                        .font(.body)
                        .foregroundStyle(.primary)
                        .lineSpacing(4)
                }

                detailCard(title: "官方網站") {
                    Link(destination: URL(string: team.websiteURL) ?? URL(string: "https://www.nba.com")!) {
                        HStack(spacing: 10) {
                            Image(systemName: "globe")
                                .foregroundStyle(teamTint)

                            Text(team.websiteURL)
                                .font(.body)
                                .foregroundStyle(.primary)
                                .multilineTextAlignment(.leading)
                        }
                    }
                }
            }
            .padding()
        }
        .background(
            LinearGradient(
                colors: [Color(.systemGroupedBackground), Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        .navigationTitle(team.chineseName)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var heroSection: some View {
        VStack(spacing: 16) {
            Image(team.logoImage)
                .resizable()
                .scaledToFit()
                .frame(width: 210, height: 210)
                .frame(maxWidth: .infinity)

            VStack(spacing: 8) {
                Text(team.englishName)
                    .font(.largeTitle.weight(.bold))
                    .multilineTextAlignment(.center)

                Text(team.chineseName)
                    .font(.title3)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 24)
        .padding(.vertical, 12)
    }

    @ViewBuilder
    private func detailCard<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(title)
                .font(.title3.weight(.bold))

            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(Color.white)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .stroke(Color.black.opacity(0.05), lineWidth: 1)
        }
        .shadow(color: Color.black.opacity(0.04), radius: 12, x: 0, y: 6)
    }

    private func detailInfoChip(label: String, value: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 14) {
            Text(label)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(teamTint)
                .frame(width: 76, alignment: .leading)

            Text(value)
                .font(.body)
                .foregroundStyle(.primary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 10)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(Color.black.opacity(0.06))
                .frame(height: 1)
        }
    }

    private func statHighlight(title: String, value: String) -> some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(teamTint.opacity(0.12))
                    .frame(width: 54, height: 54)

                Image(systemName: "trophy.fill")
                    .font(.title3)
                    .foregroundStyle(teamTint)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondary)

                Text("\(value) 座")
                    .font(.system(size: 30, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)
            }

            Spacer()
        }
        .padding(16)
        .background(teamTint.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
    }

    @ViewBuilder
    private func infoBlock<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.secondary)

            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(teamTint.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
    }
}

#Preview {
    NavigationStack {
        TeamDetailView(
            team: sampleTeams[0],
            featuredTeamNames: .constant([])
        )
    }
}
