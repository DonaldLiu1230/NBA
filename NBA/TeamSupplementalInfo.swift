import Foundation

struct TeamSupplementalInfo {
    let championships: String
    let featuredPlayers: [String]
    let recentSummary: String
}

let teamSupplementalInfo: [String: TeamSupplementalInfo] = [
    "Atlanta Hawks": TeamSupplementalInfo(
        championships: "1",
        featuredPlayers: ["CJ McCollum", "Nickeil Alexander-Walker", "Dyson Daniels"],
        recentSummary: "2025-26賽季：46勝 - 36負\n東區排名：第 6 名"
    ),
    "Boston Celtics": TeamSupplementalInfo(
        championships: "18",
        featuredPlayers: ["Derrick White", "Jaylen Brown", "Sam Hauser"],
        recentSummary: "2025-26賽季：56勝 - 26負\n東區排名：第 2 名"
    ),
    "Brooklyn Nets": TeamSupplementalInfo(
        championships: "0",
        featuredPlayers: ["Egor Demin", "Drake Powell", "Michael Porter Jr."],
        recentSummary: "2025-26賽季：20勝 - 62負\n東區排名：第 13 名"
    ),
    "Charlotte Hornets": TeamSupplementalInfo(
        championships: "0",
        featuredPlayers: ["LaMelo Ball", "Kon Knueppel", "Brandon Miller"],
        recentSummary: "2025-26賽季：44勝 - 38負\n東區排名：第 9 名"
    ),
    "Chicago Bulls": TeamSupplementalInfo(
        championships: "6",
        featuredPlayers: ["Josh Giddey", "Tre Jones", "Isaac Okoro"],
        recentSummary: "2025-26賽季：31勝 - 51負\n東區排名：第 12 名"
    ),
    "Cleveland Cavaliers": TeamSupplementalInfo(
        championships: "1",
        featuredPlayers: ["James Harden", "Donovan Mitchell", "Dean Wade"],
        recentSummary: "2025-26賽季：52勝 - 30負\n東區排名：第 4 名"
    ),
    "Dallas Mavericks": TeamSupplementalInfo(
        championships: "1",
        featuredPlayers: ["Kyrie Irving", "Max Christie", "Cooper Flagg"],
        recentSummary: "2025-26賽季：26勝 - 56負\n西區排名：第 12 名"
    ),
    "Denver Nuggets": TeamSupplementalInfo(
        championships: "1",
        featuredPlayers: ["Jamal Murray", "Christian Braun", "Cameron Johnson"],
        recentSummary: "2025-26賽季：54勝 - 28負\n西區排名：第 3 名"
    ),
    "Detroit Pistons": TeamSupplementalInfo(
        championships: "3",
        featuredPlayers: ["Cade Cunningham", "Duncan Robinson", "Ausar Thompson"],
        recentSummary: "2025-26賽季：60勝 - 22負\n東區排名：第 1 名"
    ),
    "Golden State Warriors": TeamSupplementalInfo(
        championships: "7",
        featuredPlayers: ["Stephen Curry", "Brandin Podziemski", "Gui Santos"],
        recentSummary: "2025-26賽季：37勝 - 45負\n西區排名：第 10 名"
    ),
    "Houston Rockets": TeamSupplementalInfo(
        championships: "2",
        featuredPlayers: ["Fred VanVleet", "Amen Thompson", "Kevin Durant"],
        recentSummary: "2025-26賽季：52勝 - 30負\n西區排名：第 5 名"
    ),
    "Indiana Pacers": TeamSupplementalInfo(
        championships: "0",
        featuredPlayers: ["Tyrese Haliburton", "Andrew Nembhard", "Aaron Nesmith"],
        recentSummary: "2025-26賽季：19勝 - 63負\n東區排名：第 14 名"
    ),
    "LA Clippers": TeamSupplementalInfo(
        championships: "0",
        featuredPlayers: ["Darius Garland", "Kris Dunn", "Kawhi Leonard"],
        recentSummary: "2025-26賽季：42勝 - 40負\n西區排名：第 9 名"
    ),
    "Los Angeles Lakers": TeamSupplementalInfo(
        championships: "17",
        featuredPlayers: ["Austin Reaves", "Marcus Smart", "Rui Hachimura"],
        recentSummary: "2025-26賽季：53勝 - 29負\n西區排名：第 4 名"
    ),
    "Memphis Grizzlies": TeamSupplementalInfo(
        championships: "0",
        featuredPlayers: ["Ja Morant", "Cedric Coward", "Jaylen Wells"],
        recentSummary: "2025-26賽季：25勝 - 57負\n西區排名：第 13 名"
    ),
    "Miami Heat": TeamSupplementalInfo(
        championships: "3",
        featuredPlayers: ["Davion Mitchell", "Tyler Herro", "Norman Powell"],
        recentSummary: "2025-26賽季：43勝 - 39負\n東區排名：第 10 名"
    ),
    "Milwaukee Bucks": TeamSupplementalInfo(
        championships: "2",
        featuredPlayers: ["Ryan Rollins", "Kevin Porter Jr.", "Kyle Kuzma"],
        recentSummary: "2025-26賽季：32勝 - 50負\n東區排名：第 11 名"
    ),
    "Minnesota Timberwolves": TeamSupplementalInfo(
        championships: "0",
        featuredPlayers: ["Mike Conley", "Anthony Edwards", "Jaden McDaniels"],
        recentSummary: "2025-26賽季：49勝 - 33負\n西區排名：第 6 名"
    ),
    "New Orleans Pelicans": TeamSupplementalInfo(
        championships: "0",
        featuredPlayers: ["Dejounte Murray", "Trey Murphy III", "Saddiq Bey"],
        recentSummary: "2025-26賽季：26勝 - 56負\n西區排名：第 11 名"
    ),
    "New York Knicks": TeamSupplementalInfo(
        championships: "2",
        featuredPlayers: ["Jalen Brunson", "Josh Hart", "Mikal Bridges"],
        recentSummary: "2025-26賽季：53勝 - 29負\n東區排名：第 3 名"
    ),
    "Oklahoma City Thunder": TeamSupplementalInfo(
        championships: "1",
        featuredPlayers: ["Shai Gilgeous-Alexander", "Luguentz Dort", "Jalen Williams"],
        recentSummary: "2025-26賽季：64勝 - 18負\n西區排名：第 1 名"
    ),
    "Orlando Magic": TeamSupplementalInfo(
        championships: "0",
        featuredPlayers: ["Jalen Suggs", "Desmond Bane", "Franz Wagner"],
        recentSummary: "2025-26賽季：45勝 - 37負\n東區排名：第 8 名"
    ),
    "Philadelphia 76ers": TeamSupplementalInfo(
        championships: "3",
        featuredPlayers: ["Tyrese Maxey", "VJ Edgecombe", "Kelly Oubre Jr."],
        recentSummary: "2025-26賽季：45勝 - 37負\n東區排名：第 7 名"
    ),
    "Phoenix Suns": TeamSupplementalInfo(
        championships: "0",
        featuredPlayers: ["Devin Booker", "Jalen Green", "Jordan Goodwin"],
        recentSummary: "2025-26賽季：45勝 - 37負\n西區排名：第 8 名"
    ),
    "Portland Trail Blazers": TeamSupplementalInfo(
        championships: "1",
        featuredPlayers: ["Scoot Henderson", "Jrue Holiday", "Toumani Camara"],
        recentSummary: "2025-26賽季：42勝 - 40負\n西區排名：第 7 名"
    ),
    "Sacramento Kings": TeamSupplementalInfo(
        championships: "1",
        featuredPlayers: ["Russell Westbrook", "Zach LaVine", "DeMar DeRozan"],
        recentSummary: "2025-26賽季：22勝 - 60負\n西區排名：第 14 名"
    ),
    "San Antonio Spurs": TeamSupplementalInfo(
        championships: "5",
        featuredPlayers: ["De'Aaron Fox", "Stephon Castle", "Devin Vassell"],
        recentSummary: "2025-26賽季：62勝 - 20負\n西區排名：第 2 名"
    ),
    "Toronto Raptors": TeamSupplementalInfo(
        championships: "1",
        featuredPlayers: ["Immanuel Quickley", "Brandon Ingram", "RJ Barrett"],
        recentSummary: "2025-26賽季：46勝 - 36負\n東區排名：第 5 名"
    ),
    "Utah Jazz": TeamSupplementalInfo(
        championships: "0",
        featuredPlayers: ["Keyonte George", "Ace Bailey", "Lauri Markkanen"],
        recentSummary: "2025-26賽季：22勝 - 60負\n西區排名：第 15 名"
    ),
    "Washington Wizards": TeamSupplementalInfo(
        championships: "1",
        featuredPlayers: ["Trae Young", "Kyshawn George", "Bilal Coulibaly"],
        recentSummary: "2025-26賽季：17勝 - 65負\n東區排名：第 15 名"
    )
]
