import Foundation

let sampleTeams: [NBATeam] = [
    // Eastern Conference / Atlantic Division

    NBATeam(
        englishName: "Boston Celtics",
        chineseName: "波士頓塞爾提克",
        city: "Boston（波士頓）",
        conference: "Eastern（東區）",
        division: "Atlantic（大西洋組）",
        arena: "TD Garden（TD花園）",
        logoImage: "celtics",
        description: "Boston Celtics（波士頓塞爾提克）是 NBA 歷史最悠久、最具冠軍傳統的球隊之一。球隊以團隊籃球、強悍防守與深厚歷史文化聞名，也和 Los Angeles Lakers（洛杉磯湖人）有經典宿敵關係。",
        websiteURL: "https://www.nba.com/celtics"
    ),

    NBATeam(
        englishName: "Brooklyn Nets",
        chineseName: "布魯克林籃網",
        city: "Brooklyn（布魯克林）",
        conference: "Eastern（東區）",
        division: "Atlantic（大西洋組）",
        arena: "Barclays Center（巴克萊中心）",
        logoImage: "nets",
        description: "Brooklyn Nets（布魯克林籃網）代表紐約市布魯克林區，球隊形象和城市街頭文化、潮流感有很強連結。近年籃網曾聚集多位明星球員，也讓球隊在全球球迷間有很高討論度。",
        websiteURL: "https://www.nba.com/nets"
    ),

    NBATeam(
        englishName: "New York Knicks",
        chineseName: "紐約尼克",
        city: "New York（紐約）",
        conference: "Eastern（東區）",
        division: "Atlantic（大西洋組）",
        arena: "Madison Square Garden（麥迪遜廣場花園）",
        logoImage: "knicks",
        description: "New York Knicks（紐約尼克）是 NBA 最具代表性的老牌球隊之一，主場 Madison Square Garden 被視為籃球聖地。即使多年戰績起伏，尼克仍擁有非常熱情的球迷與強烈的城市認同。",
        websiteURL: "https://www.nba.com/knicks"
    ),

    NBATeam(
        englishName: "Philadelphia 76ers",
        chineseName: "費城七六人",
        city: "Philadelphia（費城）",
        conference: "Eastern（東區）",
        division: "Atlantic（大西洋組）",
        arena: "Xfinity Mobile Arena（Xfinity Mobile體育館）",
        logoImage: "76ers",
        description: "Philadelphia 76ers（費城七六人）是一支充滿歷史感的球隊，隊名呼應美國獨立歷史中的 1776 年。球隊曾出現許多傳奇球星，也常以天賦中鋒與明星球員作為建隊核心。",
        websiteURL: "https://www.nba.com/sixers"
    ),

    NBATeam(
        englishName: "Toronto Raptors",
        chineseName: "多倫多暴龍",
        city: "Toronto（多倫多）",
        conference: "Eastern（東區）",
        division: "Atlantic（大西洋組）",
        arena: "Scotiabank Arena（豐業銀行體育館）",
        logoImage: "raptors",
        description: "Toronto Raptors（多倫多暴龍）是目前 NBA 唯一來自加拿大的球隊。2019 年暴龍拿下隊史首座 NBA 總冠軍，也讓加拿大籃球文化在全球舞台上更加受到重視。",
        websiteURL: "https://www.nba.com/raptors"
    ),

    // Eastern Conference / Central Division

    NBATeam(
        englishName: "Chicago Bulls",
        chineseName: "芝加哥公牛",
        city: "Chicago（芝加哥）",
        conference: "Eastern（東區）",
        division: "Central（中央組）",
        arena: "United Center（聯合中心）",
        logoImage: "bulls",
        description: "Chicago Bulls（芝加哥公牛）因 Michael Jordan（麥可・喬丹）時代的兩次三連霸而成為全球最知名的籃球品牌之一。公牛隊象徵 1990 年代 NBA 王朝，也代表競爭力、明星魅力與冠軍文化。",
        websiteURL: "https://www.nba.com/bulls"
    ),

    NBATeam(
        englishName: "Cleveland Cavaliers",
        chineseName: "克里夫蘭騎士",
        city: "Cleveland（克里夫蘭）",
        conference: "Eastern（東區）",
        division: "Central（中央組）",
        arena: "Rocket Arena（火箭體育館）",
        logoImage: "cavaliers",
        description: "Cleveland Cavaliers（克里夫蘭騎士）最知名的時刻是 2016 年奪下隊史首座 NBA 總冠軍。那次冠軍不只屬於球隊，也被視為克里夫蘭城市體育史上非常重要的情感記憶。",
        websiteURL: "https://www.nba.com/cavaliers"
    ),

    NBATeam(
        englishName: "Detroit Pistons",
        chineseName: "底特律活塞",
        city: "Detroit（底特律）",
        conference: "Eastern（東區）",
        division: "Central（中央組）",
        arena: "Little Caesars Arena（小凱薩體育館）",
        logoImage: "pistons",
        description: "Detroit Pistons（底特律活塞）以強硬、防守與身體對抗聞名，特別是 Bad Boys 時代建立了鮮明球隊形象。活塞隊史上的冠軍隊伍常展現團隊防守與堅韌精神。",
        websiteURL: "https://www.nba.com/pistons"
    ),

    NBATeam(
        englishName: "Indiana Pacers",
        chineseName: "印第安納溜馬",
        city: "Indianapolis（印第安納波利斯）",
        conference: "Eastern（東區）",
        division: "Central（中央組）",
        arena: "Gainbridge Fieldhouse（甘布里吉球館）",
        logoImage: "pacers",
        description: "Indiana Pacers（印第安納溜馬）位於籃球文化深厚的印第安納州。球隊常給人紀律、團隊合作與穩定進攻的印象，也擁有忠誠的在地球迷。",
        websiteURL: "https://www.nba.com/pacers"
    ),

    NBATeam(
        englishName: "Milwaukee Bucks",
        chineseName: "密爾瓦基公鹿",
        city: "Milwaukee（密爾瓦基）",
        conference: "Eastern（東區）",
        division: "Central（中央組）",
        arena: "Fiserv Forum（費哲論壇球館）",
        logoImage: "bucks",
        description: "Milwaukee Bucks（密爾瓦基公鹿）近年以強大的身體素質、防守與禁區威脅聞名。球隊在 2021 年奪冠後，重新成為東區最具競爭力的代表球隊之一。",
        websiteURL: "https://www.nba.com/bucks"
    ),

    // Eastern Conference / Southeast Division

    NBATeam(
        englishName: "Atlanta Hawks",
        chineseName: "亞特蘭大老鷹",
        city: "Atlanta（亞特蘭大）",
        conference: "Eastern（東區）",
        division: "Southeast（東南組）",
        arena: "State Farm Arena（州立農業球館）",
        logoImage: "hawks",
        description: "Atlanta Hawks（亞特蘭大老鷹）代表美國東南部重要城市亞特蘭大。球隊近年以年輕核心、後衛進攻和快速節奏受到關注，也逐漸建立新的城市籃球形象。",
        websiteURL: "https://www.nba.com/hawks"
    ),

    NBATeam(
        englishName: "Charlotte Hornets",
        chineseName: "夏洛特黃蜂",
        city: "Charlotte（夏洛特）",
        conference: "Eastern（東區）",
        division: "Southeast（東南組）",
        arena: "Spectrum Center（光譜中心）",
        logoImage: "hornets",
        description: "Charlotte Hornets（夏洛特黃蜂）以藍綠色與紫色的視覺設計聞名，球隊風格年輕鮮明。黃蜂隊也和北卡羅來納州濃厚的籃球文化有緊密連結。",
        websiteURL: "https://www.nba.com/hornets"
    ),

    NBATeam(
        englishName: "Miami Heat",
        chineseName: "邁阿密熱火",
        city: "Miami（邁阿密）",
        conference: "Eastern（東區）",
        division: "Southeast（東南組）",
        arena: "Kaseya Center（卡西亞中心）",
        logoImage: "heat",
        description: "Miami Heat（邁阿密熱火）以 Heat Culture（熱火文化）聞名，強調紀律、體能、防守與團隊精神。球隊雖然位於充滿陽光與娛樂氣息的邁阿密，但場上風格非常強硬。",
        websiteURL: "https://www.nba.com/heat"
    ),

    NBATeam(
        englishName: "Orlando Magic",
        chineseName: "奧蘭多魔術",
        city: "Orlando（奧蘭多）",
        conference: "Eastern（東區）",
        division: "Southeast（東南組）",
        arena: "Kia Center（起亞中心）",
        logoImage: "magic",
        description: "Orlando Magic（奧蘭多魔術）隊史曾培養出多位天賦出眾的明星球員。球隊目前給人的印象是年輕、有潛力，並持續建立新的競爭核心。",
        websiteURL: "https://www.nba.com/magic"
    ),

    NBATeam(
        englishName: "Washington Wizards",
        chineseName: "華盛頓巫師",
        city: "Washington, D.C.（華盛頓特區）",
        conference: "Eastern（東區）",
        division: "Southeast（東南組）",
        arena: "Capital One Arena（第一資本體育館）",
        logoImage: "wizards",
        description: "Washington Wizards（華盛頓巫師）代表美國首都華盛頓特區。球隊歷史中曾有多位明星球員，也承載著首都城市的運動文化與球迷期待。",
        websiteURL: "https://www.nba.com/wizards"
    ),

    // Western Conference / Northwest Division

    NBATeam(
        englishName: "Denver Nuggets",
        chineseName: "丹佛金塊",
        city: "Denver（丹佛）",
        conference: "Western（西區）",
        division: "Northwest（西北組）",
        arena: "Ball Arena（波爾體育館）",
        logoImage: "nuggets",
        description: "Denver Nuggets（丹佛金塊）以高海拔主場、流暢傳導與聰明進攻聞名。近年金塊憑藉團隊配合與核心球星的全面能力，成為西區最具代表性的強隊之一。",
        websiteURL: "https://www.nba.com/nuggets"
    ),

    NBATeam(
        englishName: "Minnesota Timberwolves",
        chineseName: "明尼蘇達灰狼",
        city: "Minneapolis（明尼亞波利斯）",
        conference: "Western（西區）",
        division: "Northwest（西北組）",
        arena: "Target Center（標靶中心）",
        logoImage: "timberwolves",
        description: "Minnesota Timberwolves（明尼蘇達灰狼）近年以年輕天賦、運動能力與防守潛力受到關注。球隊正在建立更穩定的競爭文化，也逐漸成為西區不可忽視的力量。",
        websiteURL: "https://www.nba.com/timberwolves"
    ),

    NBATeam(
        englishName: "Oklahoma City Thunder",
        chineseName: "奧克拉荷馬雷霆",
        city: "Oklahoma City（奧克拉荷馬市）",
        conference: "Western（西區）",
        division: "Northwest（西北組）",
        arena: "Paycom Center（Paycom中心）",
        logoImage: "thunder",
        description: "Oklahoma City Thunder（奧克拉荷馬雷霆）以球員養成、選秀眼光與年輕核心聞名。雷霆隊的比賽常展現速度、活力和團隊成長性，是近年最受期待的球隊之一。",
        websiteURL: "https://www.nba.com/thunder"
    ),

    NBATeam(
        englishName: "Portland Trail Blazers",
        chineseName: "波特蘭拓荒者",
        city: "Portland（波特蘭）",
        conference: "Western（西區）",
        division: "Northwest（西北組）",
        arena: "Moda Center（摩達中心）",
        logoImage: "trailblazers",
        description: "Portland Trail Blazers（波特蘭拓荒者）在美國西北地區擁有非常忠誠的球迷。球隊長期以堅韌、後衛明星與城市歸屬感聞名，是波特蘭重要的運動象徵。",
        websiteURL: "https://www.nba.com/blazers"
    ),

    NBATeam(
        englishName: "Utah Jazz",
        chineseName: "猶他爵士",
        city: "Salt Lake City（鹽湖城）",
        conference: "Western（西區）",
        division: "Northwest（西北組）",
        arena: "Delta Center（三角洲中心）",
        logoImage: "jazz",
        description: "Utah Jazz（猶他爵士）以紀律、團隊合作和強烈主場氣氛聞名。隊史上經典的擋拆進攻與穩定體系，使爵士長期保有鮮明的球隊風格。",
        websiteURL: "https://www.nba.com/jazz"
    ),

    // Western Conference / Pacific Division

    NBATeam(
        englishName: "Golden State Warriors",
        chineseName: "金州勇士",
        city: "San Francisco（舊金山）",
        conference: "Western（西區）",
        division: "Pacific（太平洋組）",
        arena: "Chase Center（大通中心）",
        logoImage: "warriors",
        description: "Golden State Warriors（金州勇士）是近代 NBA 最具代表性的球隊之一，以快速進攻、三分球和團隊傳導聞名。勇士隊改變了許多球隊對空間、投射與進攻節奏的想像。",
        websiteURL: "https://www.nba.com/warriors"
    ),

    NBATeam(
        englishName: "LA Clippers",
        chineseName: "洛杉磯快艇",
        city: "Inglewood（英格伍德）",
        conference: "Western（西區）",
        division: "Pacific（太平洋組）",
        arena: "Intuit Dome（直覺巨蛋）",
        logoImage: "clippers",
        description: "LA Clippers（洛杉磯快艇）近年努力建立不同於同城湖人的球隊文化。隨著新主場啟用，快艇也希望打造更鮮明的品牌形象與競爭力。",
        websiteURL: "https://www.nba.com/clippers"
    ),

    NBATeam(
        englishName: "Los Angeles Lakers",
        chineseName: "洛杉磯湖人",
        city: "Los Angeles（洛杉磯）",
        conference: "Western（西區）",
        division: "Pacific（太平洋組）",
        arena: "Crypto.com Arena（加密.com體育館）",
        logoImage: "lakers",
        description: "Los Angeles Lakers（洛杉磯湖人）是 NBA 歷史上最具明星光環與冠軍傳統的球隊之一。湖人隊與洛杉磯的娛樂產業、巨星文化緊密相連，也擁有全球規模的球迷。",
        websiteURL: "https://www.nba.com/lakers"
    ),

    NBATeam(
        englishName: "Phoenix Suns",
        chineseName: "鳳凰城太陽",
        city: "Phoenix（鳳凰城）",
        conference: "Western（西區）",
        division: "Pacific（太平洋組）",
        arena: "Mortgage Matchup Center（Mortgage Matchup中心）",
        logoImage: "suns",
        description: "Phoenix Suns（鳳凰城太陽）長期以進攻節奏、後衛組織與得分能力聞名。球隊代表亞利桑那州的籃球文化，也常以華麗進攻吸引球迷。",
        websiteURL: "https://www.nba.com/suns"
    ),

    NBATeam(
        englishName: "Sacramento Kings",
        chineseName: "沙加緬度國王",
        city: "Sacramento（沙加緬度）",
        conference: "Western（西區）",
        division: "Pacific（太平洋組）",
        arena: "Golden 1 Center（金州一號中心）",
        logoImage: "kings",
        description: "Sacramento Kings（沙加緬度國王）擁有非常熱情的在地球迷，球隊和沙加緬度城市認同感很強。近年國王以快速節奏、團隊進攻與年輕核心重新受到關注。",
        websiteURL: "https://www.nba.com/kings"
    ),

    // Western Conference / Southwest Division

    NBATeam(
        englishName: "Dallas Mavericks",
        chineseName: "達拉斯獨行俠",
        city: "Dallas（達拉斯）",
        conference: "Western（西區）",
        division: "Southwest（西南組）",
        arena: "American Airlines Center（美國航空中心）",
        logoImage: "mavericks",
        description: "Dallas Mavericks（達拉斯獨行俠）以技術型進攻、明星持球核心與國際球員影響力聞名。2011 年總冠軍是隊史重要成就，也讓球隊在全球擁有大量球迷。",
        websiteURL: "https://www.nba.com/mavericks"
    ),

    NBATeam(
        englishName: "Houston Rockets",
        chineseName: "休士頓火箭",
        city: "Houston（休士頓）",
        conference: "Western（西區）",
        division: "Southwest（西南組）",
        arena: "Toyota Center（豐田中心）",
        logoImage: "rockets",
        description: "Houston Rockets（休士頓火箭）隊史上曾以中鋒傳統、明星後衛和進攻創新聞名。火箭也是許多亞洲球迷熟悉的球隊，和國際籃球文化有深厚連結。",
        websiteURL: "https://www.nba.com/rockets"
    ),

    NBATeam(
        englishName: "Memphis Grizzlies",
        chineseName: "曼菲斯灰熊",
        city: "Memphis（曼菲斯）",
        conference: "Western（西區）",
        division: "Southwest（西南組）",
        arena: "FedExForum（聯邦快遞論壇球館）",
        logoImage: "grizzlies",
        description: "Memphis Grizzlies（曼菲斯灰熊）以 Grit and Grind 的強硬文化聞名，代表防守、身體對抗與城市韌性。球隊近年也透過年輕核心建立更具速度和爆發力的新風格。",
        websiteURL: "https://www.nba.com/grizzlies"
    ),

    NBATeam(
        englishName: "New Orleans Pelicans",
        chineseName: "紐奧良鵜鶘",
        city: "New Orleans（紐奧良）",
        conference: "Western（西區）",
        division: "Southwest（西南組）",
        arena: "Smoothie King Center（冰沙王中心）",
        logoImage: "pelicans",
        description: "New Orleans Pelicans（紐奧良鵜鶘）代表充滿音樂、美食與獨特文化的紐奧良。球隊近年以年輕天賦和運動能力為核心，持續尋找穩定的競爭方向。",
        websiteURL: "https://www.nba.com/pelicans"
    ),

    NBATeam(
        englishName: "San Antonio Spurs",
        chineseName: "聖安東尼奧馬刺",
        city: "San Antonio（聖安東尼奧）",
        conference: "Western（西區）",
        division: "Southwest（西南組）",
        arena: "Frost Bank Center（霜凍銀行中心）",
        logoImage: "spurs",
        description: "San Antonio Spurs（聖安東尼奧馬刺）以穩定體系、球員養成和團隊籃球聞名。馬刺是現代 NBA 最受尊敬的球隊之一，長期展現紀律、耐心與組織文化。",
        websiteURL: "https://www.nba.com/spurs"
    )
]
