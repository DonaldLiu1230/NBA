import SwiftUI

struct TeamListView: View {
    let teams = sampleTeams
    @Binding var featuredTeamNames: [String]

    private struct DivisionSectionData: Identifiable {
        let id: String
        let conference: String
        let division: String
        let teams: [NBATeam]
    }

    var easternTeams: [NBATeam] {
        teams.filter { team in
            team.conference.contains("Eastern")
        }
    }

    var westernTeams: [NBATeam] {
        teams.filter { team in
            team.conference.contains("Western")
        }
    }

    private var divisionSections: [DivisionSectionData] {
        let groupedTeams: [(String, [NBATeam])] = [
            ("Eastern", easternTeams),
            ("Western", westernTeams)
        ]

        return groupedTeams.flatMap { conference, teams in
            Dictionary(grouping: teams, by: \.division)
                .sorted { lhs, rhs in
                    teams.firstIndex(where: { $0.division == lhs.key }) ?? 0
                        < teams.firstIndex(where: { $0.division == rhs.key }) ?? 0
                }
                .map { division, teams in
                    DivisionSectionData(
                        id: "\(conference)-\(division)",
                        conference: conference,
                        division: division,
                        teams: teams
                    )
                }
        }
    }

    private func sectionTitle(conference: String, division: String) -> String {
        "\(conference) - \(divisionEnglishTitle(division))"
    }

    private func divisionEnglishTitle(_ division: String) -> String {
        if let start = division.firstIndex(of: "（") {
            return String(division[..<start])
        }

        return division
    }

    private func sectionBackgroundColor(for conference: String) -> Color {
        if conference == "Eastern" {
            return Color(red: 0.90, green: 0.95, blue: 1.0)
        }

        return Color(red: 1.0, green: 0.92, blue: 0.92)
    }

    private func isFeatured(_ team: NBATeam) -> Bool {
        featuredTeamNames.contains(team.englishName)
    }

    private func toggleFeatured(_ team: NBATeam) {
        if let index = featuredTeamNames.firstIndex(of: team.englishName) {
            featuredTeamNames.remove(at: index)
        } else {
            featuredTeamNames.append(team.englishName)
        }
    }

    private func sectionHeader(conference: String, division: String) -> some View {
        HStack(spacing: 10) {
            Circle()
                .fill(
                    conference == "Eastern"
                        ? Color(red: 0.33, green: 0.55, blue: 0.92)
                        : Color(red: 0.90, green: 0.42, blue: 0.42)
                )
                .frame(width: 8, height: 8)

            Text(sectionTitle(conference: conference, division: division))
                .font(.title3.weight(.bold))
                .foregroundStyle(Color.primary)
        }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 16)
            .padding(.vertical, 11)
            .background(sectionBackgroundColor(for: conference))
            .overlay(alignment: .bottom) {
                Rectangle()
                    .fill(Color.black.opacity(0.08))
                    .frame(height: 1)
            }
            .overlay(alignment: .leading) {
                Rectangle()
                    .fill(Color.white.opacity(0.45))
                    .frame(width: 1)
            }
    }

    private func sectionView(_ section: DivisionSectionData) -> some View {
        Section {
            VStack(spacing: 12) {
                ForEach(section.teams) { team in
                    ZStack(alignment: .trailing) {
                        NavigationLink {
                            TeamDetailView(
                                team: team,
                                featuredTeamNames: $featuredTeamNames
                            )
                        } label: {
                            TeamRowView(team: team, isFeatured: isFeatured(team))
                                .padding(.horizontal, 16)
                        }
                        .buttonStyle(.plain)

                        Button {
                            toggleFeatured(team)
                        } label: {
                            Image(systemName: isFeatured(team) ? "star.fill" : "star")
                                .font(.headline.weight(.bold))
                                .foregroundStyle(
                                    isFeatured(team)
                                        ? Color(red: 0.94, green: 0.69, blue: 0.14)
                                        : Color(red: 0.42, green: 0.47, blue: 0.56)
                                )
                                .frame(width: 35, height: 35)
                                .background(Color.white.opacity(0.92))
                                .clipShape(Circle())
                                .shadow(color: Color.black.opacity(0.10), radius: 10, x: 0, y: 5)
                        }
                        .buttonStyle(.plain)
                        .padding(.trailing, 34)
                    }
                }
            }
            .padding(.vertical, 12)
        } header: {
            sectionHeader(conference: section.conference, division: section.division)
        }
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 16) {
                    Image("NBA")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 42, height: 42)

                    Text("NBA 球隊圖鑑")
                        .font(.largeTitle)
                        .bold()
                }
                .padding(.horizontal, 20)
                .padding(.top, 26)
                .padding(.bottom, 10)

                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 0, pinnedViews: [.sectionHeaders]) {
                        ForEach(divisionSections) { section in
                            sectionView(section)
                        }
                    }
                    .padding(.top, 0)
                }
                .background(Color(.systemBackground))
            }
            .background(Color(.systemBackground))
        }
    }
}

#Preview {
    TeamListView(featuredTeamNames: .constant([]))
}
