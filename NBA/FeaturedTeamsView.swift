import SwiftUI

struct FeaturedTeamsView: View {
    @Binding var featuredTeamNames: [String]

    private var featuredTeams: [NBATeam] {
        sampleTeams.filter { team in
            featuredTeamNames.contains(team.englishName)
        }
    }

    var body: some View {
        NavigationStack {
            if featuredTeams.isEmpty {
                emptyState
                    .navigationTitle("精選球隊")
            } else {
                TabView {
                    ForEach(featuredTeams) { team in
                        ScrollView {
                            VStack(alignment: .leading, spacing: 20) {
                                heroSection(for: team)

                                // 重點摘要（精簡版本）
                                detailCard(title: "重點摘要") {
                                    let info = supplementalInfo(for: team)
                                    VStack(alignment: .leading, spacing: 14) {
                                        // 總冠軍次數重點
                                        statHighlight(title: "總冠軍次數", value: info.championships, tint: teamTint(for: team))

                                        // 當家球星（只顯示前兩位）
                                        infoBlock(title: "當家球星", tint: teamTint(for: team).opacity(0.06)) {
                                            let players = Array(info.featuredPlayers.prefix(2))
                                            if players.isEmpty {
                                                Text("尚未補充")
                                                    .font(.body)
                                                    .foregroundStyle(.secondary)
                                            } else {
                                                VStack(alignment: .leading, spacing: 8) {
                                                    ForEach(players, id: \.self) { player in
                                                        HStack(spacing: 10) {
                                                            Circle()
                                                                .fill(teamTint(for: team).opacity(0.85))
                                                                .frame(width: 7, height: 7)
                                                            Text(player)
                                                                .font(.body)
                                                                .foregroundStyle(.primary)
                                                        }
                                                    }
                                                }
                                            }
                                        }

                                        // 近期戰績（只顯示前兩點）
                                        infoBlock(title: "近期戰績", tint: teamTint(for: team).opacity(0.06)) {
                                            let highlights = Array(seasonHighlights(for: team).prefix(2))
                                            if highlights.isEmpty {
                                                Text("尚未補充")
                                                    .font(.body)
                                                    .foregroundStyle(.secondary)
                                            } else {
                                                VStack(alignment: .leading, spacing: 8) {
                                                    ForEach(highlights, id: \.self) { item in
                                                        HStack(alignment: .top, spacing: 10) {
                                                            Image(systemName: "checkmark.circle.fill")
                                                                .font(.footnote)
                                                                .foregroundStyle(teamTint(for: team))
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
                                }

                                // 導航至完整頁面
                                NavigationLink {
                                    TeamDetailView(team: team, featuredTeamNames: $featuredTeamNames)
                                } label: {
                                    Text("查看完整介紹")
                                        .font(.headline)
                                        .foregroundStyle(.white)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 14)
                                        .background(teamTint(for: team))
                                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                                }
                                .buttonStyle(.plain)
                            }
                            .padding()
                        }
                        .background(
                            LinearGradient(
                                colors: [teamTint(for: team).opacity(0.10), Color(.systemGroupedBackground)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                    }
                }
                .tabViewStyle(.page)
                .indexViewStyle(.page(backgroundDisplayMode: .always))
                .navigationTitle("精選球隊")
            }
        }
    }

    // MARK: - Empty State
    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "star")
                .font(.system(size: 80))

            Text("尚未加入精選球隊")
                .font(.title)

            Text("""
                 請在球隊列表卡片按下星星，
                 將球隊加入精選。
                 """)
                .font(.body)
                .multilineTextAlignment(.center)
                .padding()
        }
    }

    // MARK: - Helpers & Components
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

    private func teamTint(for team: NBATeam) -> Color {
        team.conference.contains("Eastern")
            ? Color(red: 0.28, green: 0.53, blue: 0.91)
            : Color(red: 0.88, green: 0.40, blue: 0.38)
    }

    private func supplementalInfo(for team: NBATeam) -> TeamSupplementalInfo {
        teamSupplementalInfo[team.englishName] ??
            TeamSupplementalInfo(
                championships: "0",
                featuredPlayers: [],
                recentSummary: "目前尚未補充近年戰績摘要。"
            )
    }

    private func seasonHighlights(for team: NBATeam) -> [String] {
        supplementalInfo(for: team)
            .recentSummary
            .components(separatedBy: "\n")
            .map { String($0).trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { $0.isEmpty == false }
    }

    private func divisionEnglishTitle(_ division: String) -> String {
        if let start = division.firstIndex(of: "（") {
            return String(division[..<start])
        }
        return division
    }

    private func divisionChineseTitle(_ division: String) -> String {
        if let start = division.firstIndex(of: "（"),
           let end = division.firstIndex(of: "）"), start < end {
            let innerStart = division.index(after: start)
            return String(division[innerStart..<end])
        }
        return division
    }
    
    @ViewBuilder
    private func chip(text: String, icon: String? = nil, tint: Color, filled: Bool) -> some View {
        HStack(spacing: 6) {
            if let icon {
                Image(systemName: icon)
                    .font(.footnote.weight(.semibold))
            }
            Text(text)
                .font(.body.weight(.semibold))
                .multilineTextAlignment(.center)
        }
        .foregroundStyle(filled ? Color.white : tint)
        .padding(.horizontal, 14)
        .padding(.vertical, 7)
        .background(
            Group {
                if filled {
                    LinearGradient(
                        colors: [tint, tint.opacity(0.85)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                } else {
                    tint.opacity(0.10)
                }
            }
        )
        .clipShape(Capsule())
        .overlay(
            Capsule().stroke(filled ? Color.white.opacity(0.20) : tint.opacity(0.35), lineWidth: 1)
        )
        .shadow(color: (filled ? tint.opacity(0.24) : tint.opacity(0.16)), radius: filled ? 8 : 4, x: 0, y: filled ? 4 : 2)
    }

    @ViewBuilder
    private func heroSection(for team: NBATeam) -> some View {
        ZStack(alignment: .topTrailing) {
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

                VStack(spacing: 12) {
                    HStack {
                        chip(
                            text: "\(team.conference)",
                            icon: "globe",
                            tint: teamTint(for: team),
                            filled: true
                        )
                    }
                    .frame(maxWidth: .infinity, alignment: .center)

                    HStack {
                        chip(
                            text: "\(divisionEnglishTitle(team.division))（\(divisionChineseTitle(team.division))）",
                            icon: "square.grid.2x2",
                            tint: teamTint(for: team),
                            filled: false
                        )
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 24)
            .padding(.vertical, 12)

            // 星號快捷切換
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
                    .frame(width: 36, height: 36)
                    .background(Color.white.opacity(0.95))
                    .clipShape(Circle())
                    .shadow(color: Color.black.opacity(0.10), radius: 10, x: 0, y: 5)
            }
            .buttonStyle(.plain)
            .padding(.trailing, 8)
            .padding(.top, 8)
        }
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

    private func statHighlight(title: String, value: String, tint: Color) -> some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(tint.opacity(0.12))
                    .frame(width: 54, height: 54)

                Image(systemName: "trophy.fill")
                    .font(.title3)
                    .foregroundStyle(tint)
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
        .background(tint.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
    }

    @ViewBuilder
    private func infoBlock<Content: View>(title: String, tint: Color, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.secondary)

            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(tint)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
    }
}

#Preview {
    FeaturedTeamsView(
        featuredTeamNames: .constant([
            "Boston Celtics",
            "Golden State Warriors",
            "Los Angeles Lakers"
        ])
    )
}

