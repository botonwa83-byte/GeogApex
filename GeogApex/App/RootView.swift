import SwiftUI

struct RootView: View {
    @State private var passedPromo: Bool = {
        let args = ProcessInfo.processInfo.arguments
        return args.contains("-skipPromo") || args.contains { $0.hasPrefix("-demo") }
    }()

    var body: some View {
        ZStack {
            if passedPromo {
                MainTabView()
                    .transition(.opacity)
            } else {
                PromoView {
                    withAnimation(.easeInOut(duration: 0.35)) {
                        passedPromo = true
                    }
                }
                .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.35), value: passedPromo)
    }
}

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            AscentPathView()
                .tabItem { Label("登顶之路", systemImage: "map") }
                .tag(0)

            TrainingView()
                .tabItem { Label("答案工厂", systemImage: "text.append") }
                .tag(1)

            GeoToolboxView()
                .tabItem { Label("地理工具", systemImage: "square.grid.2x2") }
                .tag(2)

            MoreView()
                .tabItem { Label("我的", systemImage: "person.crop.circle") }
                .tag(3)
        }
        .tint(.apexLava)
    }
}

struct GeoToolboxView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                    hero
                    primaryTools
                    methodTools
                }
                .padding(Spacing.lg)
                .padding(.bottom, Spacing.xxl)
                .readableWidth()
            }
            .background(Color.apexBackground.ignoresSafeArea())
            .navigationTitle("地理工具")
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack(alignment: .top, spacing: Spacing.md) {
                Image(systemName: "square.grid.2x2.fill")
                    .font(.system(size: 32))
                    .foregroundColor(.white)
                    .frame(width: 56, height: 56)
                    .background(Color.white.opacity(0.18))
                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
                VStack(alignment: .leading, spacing: 5) {
                    Text("地理工具台")
                        .font(.title2.weight(.black))
                        .foregroundColor(.white)
                    Text("把地理的抽象考点拆成三类工具：讲透难点、具象漫游、概念联通。每个入口只做一件事。")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            HStack(spacing: Spacing.sm) {
                TagChip(text: "难点", color: .white)
                TagChip(text: "情境", color: .white)
                TagChip(text: "网络", color: .white)
            }
        }
        .padding(Spacing.lg)
        .background(
            LinearGradient(colors: [.apexBlue, .apexTeal, .apexGold],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: Radius.hero, style: .continuous))
    }

    private var primaryTools: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "核心工具", systemImage: "hammer", accent: .apexBlue)
            NavigationLink { HardPointLabView() } label: {
                toolRow(icon: "lightbulb.max",
                        color: .apexLava,
                        title: "难点讲透",
                        subtitle: "高频难点按规律、骨架、陷阱拆开讲",
                        badge: "\(HardPointLabData.hardPoints.count)专题")
            }
            .buttonStyle(.plain)

            NavigationLink { GeoWanderView() } label: {
                toolRow(icon: "globe.asia.australia",
                        color: .apexTeal,
                        title: "地理漫游",
                        subtitle: "用一阵风、一滴水、一座城串起抽象考点",
                        badge: "\(GeoWanderData.events.count)事件")
            }
            .buttonStyle(.plain)

            NavigationLink { ConceptGraphView() } label: {
                toolRow(icon: "network",
                        color: .apexViolet,
                        title: "概念星图",
                        subtitle: "看气候、水文、区位、区域之间的联系",
                        badge: "\(ConceptGraphData.nodes.count)节点")
            }
            .buttonStyle(.plain)
        }
    }

    private var methodTools: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "专项方法", systemImage: "shield.lefthalf.filled", accent: .apexGold)
            NavigationLink { TrapDrillView() } label: {
                toolRow(icon: "exclamationmark.triangle",
                        color: .apexDanger,
                        title: "选择题排雷",
                        subtitle: "定位错误、图表误读、因果倒置专项纠错",
                        badge: "\(TrapDrillData.all.count)")
            }
            .buttonStyle(.plain)

            NavigationLink { SubjectMatrixView() } label: {
                toolRow(icon: "tablecells",
                        color: .apexBlue,
                        title: "地理要素矩阵",
                        subtitle: "自然、人文、区域、生态四类角度组织答案",
                        badge: "\(SubjectMatrixData.all.count)")
            }
            .buttonStyle(.plain)

            NavigationLink { AnswerTemplateView() } label: {
                toolRow(icon: "doc.text",
                        color: .apexEmerald,
                        title: "答案模板库",
                        subtitle: "成因、措施、影响、评价、对比题型模板",
                        badge: "\(AnswerTemplateData.all.count)")
            }
            .buttonStyle(.plain)
        }
    }

    private func toolRow(icon: String, color: Color, title: String, subtitle: String, badge: String) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
                .frame(width: 46, height: 46)
                .background(color.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(AppFont.cardTitle)
                    .foregroundColor(.primary)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            Spacer(minLength: 0)
            TagChip(text: badge, color: color)
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .cardSurface()
    }
}

struct GeoWanderView: View {
    @State private var revealedHint = false
    private let pocketStop = GeoWanderData.stops[0]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                    hero
                    journeyMap
                    todayPocket
                    scorePatternEngine
                    eventTimeline
                    routePicker
                    miniChallenges
                }
                .padding(Spacing.lg)
                .padding(.bottom, Spacing.xxl)
                .readableWidth()
            }
            .background(Color.apexBackground.ignoresSafeArea())
            .navigationTitle("地理漫游")
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack(alignment: .top, spacing: Spacing.md) {
                Image(systemName: "globe.asia.australia.fill")
                    .font(.system(size: 34))
                    .foregroundColor(.white)
                    .frame(width: 58, height: 58)
                    .background(Color.white.opacity(0.18))
                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner, style: .continuous))
                VStack(alignment: .leading, spacing: 5) {
                    Text("把抽象地理变成高分规律")
                        .font(.title2.weight(.black))
                        .foregroundColor(.white)
                    Text("用事件记考点，用规律拆题目：看到材料信号，就知道该调哪套因果链、区位矩阵和答题模板。")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            HStack(spacing: Spacing.sm) {
                TagChip(text: "规律", color: .white)
                TagChip(text: "干货", color: .white)
                TagChip(text: "提分", color: .white)
            }
        }
        .padding(Spacing.lg)
        .background(
            LinearGradient(colors: [.apexTeal, .apexBlue, .apexGold],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: Radius.hero, style: .continuous))
    }

    private var journeyMap: some View {
        HStack(spacing: Spacing.sm) {
            compactStep("识", "看信号", "scope", .apexBlue)
            Image(systemName: "chevron.right")
                .font(.caption.weight(.bold))
                .foregroundColor(.secondary)
            compactStep("讲", "走事件", "timeline.selection", .apexGold)
            Image(systemName: "chevron.right")
                .font(.caption.weight(.bold))
                .foregroundColor(.secondary)
            compactStep("练", "去闯关", "gamecontroller", .apexTeal)
        }
        .cardSurface()
    }

    private func compactStep(_ mark: String, _ title: String, _ icon: String, _ color: Color) -> some View {
        VStack(spacing: 5) {
            Image(systemName: icon)
                .font(.headline)
                .foregroundColor(color)
                .frame(width: 34, height: 34)
                .background(color.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: Radius.chip))
            Text(mark)
                .font(AppFont.cardTitle)
            Text(title)
                .font(.caption2)
                .foregroundColor(.secondary)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
    }

    private var todayPocket: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "今日地理盲盒", systemImage: "sparkles", accent: .apexGold)
            HStack(alignment: .top, spacing: Spacing.md) {
                Image(systemName: pocketStop.icon)
                    .font(.title2)
                    .foregroundColor(pocketStop.color)
                    .frame(width: 48, height: 48)
                    .background(pocketStop.color.opacity(0.13))
                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
                VStack(alignment: .leading, spacing: 6) {
                    Text(pocketStop.quickQuestion)
                        .font(AppFont.cardTitle)
                    Text(revealedHint ? pocketStop.playfulHint : "先猜一下，再看地理解释。")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            revealedHint.toggle()
                        }
                    } label: {
                        Label(revealedHint ? "收起提示" : "看提示", systemImage: revealedHint ? "eye.slash" : "eye")
                            .font(.caption.weight(.semibold))
                    }
                    .buttonStyle(.bordered)
                    .tint(pocketStop.color)
                }
            }
        }
        .cardSurface()
    }

    private var scorePatternEngine: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "高分规律引擎", systemImage: "brain.head.profile", accent: .apexLava)
            Text("地理题不是背散点，而是识别信号、套入结构、写出因果。先把常考题型压缩成几条可复用的拿分规律。")
                .font(.caption)
                .foregroundColor(.secondary)

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 165), spacing: Spacing.md)], spacing: Spacing.md) {
                ForEach(GeoWanderData.patterns) { pattern in
                    NavigationLink {
                        GeoScorePatternDetailView(pattern: pattern)
                    } label: {
                        VStack(alignment: .leading, spacing: Spacing.sm) {
                            HStack {
                                Image(systemName: pattern.icon)
                                    .foregroundColor(pattern.color)
                                Spacer()
                                TagChip(text: pattern.examScene, color: pattern.color)
                            }
                            Text(pattern.title)
                                .font(AppFont.cardTitle)
                                .foregroundColor(.primary)
                                .lineLimit(2)
                            Text(pattern.oneLineRule)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .lineLimit(3)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .cardSurface(padding: Spacing.md)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var eventTimeline: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "具象事件线", systemImage: "timeline.selection", accent: .apexBlue)
            Text("把高频难点串成能想象的事件：先看发生了什么，再把每一步翻译成考点。")
                .font(.caption)
                .foregroundColor(.secondary)

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 160), spacing: Spacing.md)], spacing: Spacing.md) {
                ForEach(GeoWanderData.events) { event in
                    NavigationLink {
                        GeoConcreteEventDetailView(event: event)
                    } label: {
                        VStack(alignment: .leading, spacing: Spacing.sm) {
                            HStack {
                                Image(systemName: event.icon)
                                    .foregroundColor(event.color)
                                Spacer()
                                TagChip(text: event.examTag, color: event.color)
                            }
                            Text(event.title)
                                .font(AppFont.cardTitle)
                                .foregroundColor(.primary)
                                .lineLimit(2)
                            Text(event.subtitle)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .lineLimit(2)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .cardSurface(padding: Spacing.md)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var routePicker: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "漫游路线", systemImage: "point.topleft.down.curvedto.point.bottomright.up", accent: .apexTeal)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: Spacing.md)], spacing: Spacing.md) {
                ForEach(GeoWanderData.stops) { stop in
                    NavigationLink {
                        GeoWanderStopDetailView(stop: stop)
                    } label: {
                        VStack(alignment: .leading, spacing: Spacing.sm) {
                            HStack {
                                Image(systemName: stop.icon)
                                    .foregroundColor(stop.color)
                                Spacer()
                                TagChip(text: stop.badge, color: stop.color)
                            }
                            Text(stop.title)
                                .font(AppFont.cardTitle)
                                .foregroundColor(.primary)
                                .lineLimit(2)
                            Text(stop.subtitle)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .lineLimit(2)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .cardSurface(padding: Spacing.md)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var miniChallenges: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "轻挑战", systemImage: "gamecontroller", accent: .apexViolet)
            ForEach(GeoWanderData.challenges) { challenge in
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    HStack(spacing: Spacing.md) {
                        Image(systemName: challenge.icon)
                            .font(.title3)
                            .foregroundColor(challenge.color)
                            .frame(width: 42, height: 42)
                            .background(challenge.color.opacity(0.12))
                            .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
                        VStack(alignment: .leading, spacing: 3) {
                            Text(challenge.title)
                                .font(AppFont.cardTitle)
                            Text(challenge.prompt)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .lineLimit(2)
                        }
                        Spacer(minLength: 0)
                    }
                    HStack(spacing: Spacing.sm) {
                        ForEach(challenge.tags, id: \.self) { tag in
                            TagChip(text: tag, color: challenge.color)
                        }
                    }
                }
                .cardSurface()
            }
        }
    }
}

struct GeoWanderStop: Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let badge: String
    let icon: String
    let color: Color
    let story: String
    let quickQuestion: String
    let playfulHint: String
    let knowledgeIds: [String]
    let examMoves: [String]
}

struct GeoMiniChallenge: Identifiable {
    let id: String
    let title: String
    let prompt: String
    let icon: String
    let color: Color
    let tags: [String]
}

struct GeoScorePattern: Identifiable {
    let id: String
    let title: String
    let examScene: String
    let oneLineRule: String
    let icon: String
    let color: Color
    let triggers: [String]
    let answerSteps: [String]
    let quickUse: String
    let trap: String
    let knowledgeIds: [String]
}

struct GeoConcreteEvent: Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let story: String
    let examTag: String
    let icon: String
    let color: Color
    let steps: [GeoConcreteEventStep]
    let examSentence: String
}

struct GeoConcreteEventStep: Identifiable {
    let id: String
    let event: String
    let geoMeaning: String
    let knowledgeIds: [String]
}

struct GeoScorePatternDetailView: View {
    let pattern: GeoScorePattern

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                detailHero(title: pattern.title,
                           subtitle: pattern.oneLineRule,
                           icon: pattern.icon,
                           color: pattern.color)
                tagBlock("一眼识别", icon: "scope", color: pattern.color, tags: pattern.triggers)
                numberedBlock("拆题顺序", icon: "list.number", color: pattern.color, lines: pattern.answerSteps)
                textBlock("速用句", icon: "text.quote", color: .apexEmerald, text: pattern.quickUse)
                textBlock("高频陷阱", icon: "exclamationmark.triangle", color: .apexDanger, text: pattern.trap)
                knowledgeLinks(ids: pattern.knowledgeIds, color: pattern.color)
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle(pattern.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct GeoConcreteEventDetailView: View {
    let event: GeoConcreteEvent

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                detailHero(title: event.title,
                           subtitle: event.story,
                           icon: event.icon,
                           color: event.color)
                VStack(alignment: .leading, spacing: Spacing.md) {
                    SectionHeader(title: "事件拆解", systemImage: "timeline.selection", accent: event.color)
                    ForEach(Array(event.steps.enumerated()), id: \.element.id) { index, step in
                        VStack(alignment: .leading, spacing: Spacing.sm) {
                            HStack(spacing: Spacing.sm) {
                                Text("\(index + 1)")
                                    .font(AppFont.cardTitle)
                                    .foregroundColor(.white)
                                    .frame(width: 26, height: 26)
                                    .background(event.color)
                                    .clipShape(Circle())
                                Text(step.event)
                                    .font(AppFont.cardTitle)
                            }
                            Text(step.geoMeaning)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                            tagKnowledgeRow(ids: step.knowledgeIds, color: event.color)
                        }
                        .padding(.vertical, 4)
                    }
                }
                .cardSurface()
                textBlock("一句话上考场", icon: "text.append", color: .apexEmerald, text: event.examSentence)
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle(event.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct GeoWanderStopDetailView: View {
    let stop: GeoWanderStop

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                detailHero(title: stop.title,
                           subtitle: stop.story,
                           icon: stop.icon,
                           color: stop.color)
                knowledgeLinks(ids: stop.knowledgeIds, color: stop.color)
                numberedBlock("考场拿分", icon: "checkmark.seal", color: stop.color, lines: stop.examMoves)
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle(stop.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

func detailHero(title: String, subtitle: String, icon: String, color: Color) -> some View {
    VStack(alignment: .leading, spacing: Spacing.md) {
        Image(systemName: icon)
            .font(.title2)
            .foregroundColor(.white)
            .frame(width: 48, height: 48)
            .background(Color.white.opacity(0.18))
            .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
        Text(title)
            .font(.title2.weight(.black))
            .foregroundColor(.white)
        Text(subtitle)
            .font(.subheadline)
            .foregroundColor(.white.opacity(0.9))
            .fixedSize(horizontal: false, vertical: true)
    }
    .frame(maxWidth: .infinity, alignment: .leading)
    .padding(Spacing.lg)
    .background(color)
    .clipShape(RoundedRectangle(cornerRadius: Radius.hero, style: .continuous))
}

func tagBlock(_ title: String, icon: String, color: Color, tags: [String]) -> some View {
    VStack(alignment: .leading, spacing: Spacing.sm) {
        SectionHeader(title: title, systemImage: icon, accent: color)
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 82), spacing: Spacing.sm)], spacing: Spacing.sm) {
            ForEach(tags, id: \.self) { tag in
                TagChip(text: tag, color: color)
            }
        }
    }
    .cardSurface()
}

func numberedBlock(_ title: String, icon: String, color: Color, lines: [String]) -> some View {
    VStack(alignment: .leading, spacing: Spacing.sm) {
        SectionHeader(title: title, systemImage: icon, accent: color)
        ForEach(Array(lines.enumerated()), id: \.offset) { index, line in
            HStack(alignment: .top, spacing: Spacing.sm) {
                Text("\(index + 1)")
                    .font(AppFont.chip)
                    .foregroundColor(.white)
                    .frame(width: 21, height: 21)
                    .background(color)
                    .clipShape(Circle())
                Text(line)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
    .cardSurface()
}

func textBlock(_ title: String, icon: String, color: Color, text: String) -> some View {
    VStack(alignment: .leading, spacing: Spacing.sm) {
        SectionHeader(title: title, systemImage: icon, accent: color)
        Text(text)
            .font(.subheadline)
            .foregroundColor(.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }
    .cardSurface()
}

func knowledgeLinks(ids: [String], color: Color) -> some View {
    VStack(alignment: .leading, spacing: Spacing.sm) {
        SectionHeader(title: "关联考点", systemImage: "link", accent: color)
        ForEach(ids, id: \.self) { id in
            if let point = MainLineData.knowledge(id: id) {
                NavigationLink {
                    GeoKnowledgeDetailView(point: point)
                } label: {
                    HStack(spacing: Spacing.md) {
                        TagChip(text: point.grade.rawValue, color: .grade(point.grade))
                        Text(point.title)
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(.primary)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                }
                .buttonStyle(.plain)
            }
        }
    }
    .cardSurface()
}

private func tagKnowledgeRow(ids: [String], color: Color) -> some View {
    LazyVGrid(columns: [GridItem(.adaptive(minimum: 88), spacing: Spacing.sm)], spacing: Spacing.sm) {
        ForEach(ids, id: \.self) { id in
            if let point = MainLineData.knowledge(id: id) {
                TagChip(text: point.title, color: color)
            }
        }
    }
}

enum GeoWanderData {
    static let patterns: [GeoScorePattern] = [
        GeoScorePattern(
            id: "position_first",
            title: "先定位，再解释",
            examScene: "区域题",
            oneLineRule: "所有区域题先把位置、地形、气候、水文和人类活动框住，后面的原因、影响、措施才不会飘。",
            icon: "scope",
            color: .apexBlue,
            triggers: ["经纬度", "区域图", "某地", "比较差异"],
            answerSteps: [
                "读经纬度、海陆位置和轮廓，判断大区域背景。",
                "抓地形、气候、水文、资源这四个自然底盘。",
                "再看人口、产业、交通、政策等人文条件。",
                "最后回到设问，写原因、评价或措施。"
            ],
            quickUse: "该区域位于……，受……自然条件和……人文条件共同影响，因此形成……特征。",
            trap: "只凭地名或常识作答，容易漏掉图中的限定信息。",
            knowledgeIds: ["k0301", "k0302", "k1301"]
        ),
        GeoScorePattern(
            id: "factor_matrix",
            title: "区位题用矩阵",
            examScene: "区位题",
            oneLineRule: "农业、工业、城市功能区都不是背单因子，而是自然基础、成本效率、市场联系、环境约束一起判断。",
            icon: "square.grid.2x2",
            color: .apexGold,
            triggers: ["区位", "选址", "布局", "转移"],
            answerSteps: [
                "先区分农业、工业、商业、居住或交通场景。",
                "自然类写气候、地形、土壤、水源、资源。",
                "人文类写市场、交通、劳动力、技术、政策、地价。",
                "评价题必须补上生态环境和可持续约束。"
            ],
            quickUse: "其区位优势主要表现为……；限制因素是……；优化方向应围绕……展开。",
            trap: "区位题不能只写优势，设问若有评价、影响、可持续，必须写限制和风险。",
            knowledgeIds: ["k1002", "k1101", "k1201", "k1202"]
        ),
        GeoScorePattern(
            id: "process_chain",
            title: "自然题写因果链",
            examScene: "成因题",
            oneLineRule: "自然地理难点本质是过程：能量或水分从哪里来，经过什么环节，最后造成什么现象。",
            icon: "arrow.triangle.branch",
            color: .apexTeal,
            triggers: ["成因", "过程", "形成", "为什么"],
            answerSteps: [
                "先找主导动力：太阳辐射、气压差、重力、流水、风力或板块运动。",
                "再写中间过程：受热、抬升、冷却、侵蚀、搬运、堆积。",
                "补充条件：地形、季节、植被、岩性、洋流或人类活动。",
                "最后落到图示现象：多雨、干旱、冲积扇、三角洲等。"
            ],
            quickUse: "由于……提供动力，在……条件下经过……过程，最终导致……现象。",
            trap: "只写结果不写过程，综合题通常拿不到完整过程分。",
            knowledgeIds: ["k0501", "k0601", "k0701", "k0801"]
        ),
        GeoScorePattern(
            id: "chart_decoder",
            title: "图表题先读规则",
            examScene: "读图题",
            oneLineRule: "先读标题、图例、单位、坐标和时间，再谈趋势、峰谷、结构和异常点。",
            icon: "chart.xyaxis.line",
            color: .apexViolet,
            triggers: ["等值线", "统计图", "坐标轴", "图例"],
            answerSteps: [
                "先看图名、图例、单位、比例尺和方向。",
                "等值线看数值大小、疏密、弯曲和闭合中心。",
                "统计图看变化趋势、峰值谷值、占比结构和转折点。",
                "把图中信息翻译成地理原因或区域差异。"
            ],
            quickUse: "图示显示……呈……变化，说明……因素增强或减弱，并可能造成……影响。",
            trap: "忽略单位、图例和南北半球季节，是选择题高频失分点。",
            knowledgeIds: ["k0602", "k1601", "k1602", "k1701"]
        ),
        GeoScorePattern(
            id: "answer_layering",
            title: "综合题按层拿分",
            examScene: "综合题",
            oneLineRule: "高分答案不是堆模板，而是关键词、因果链、材料落点、区域限定四件套。",
            icon: "text.append",
            color: .apexEmerald,
            triggers: ["分析", "评价", "措施", "影响"],
            answerSteps: [
                "先判断设问类型：原因、影响、评价、措施或比较。",
                "每一点用地理术语开头，避免口语化。",
                "接材料信息，写清因果链或利弊方向。",
                "措施题要针对问题，评价题要利弊兼顾。"
            ],
            quickUse: "从……看，材料中……表明……，因此会促进或限制……；应通过……进行优化。",
            trap: "只写大词不贴材料，通常只能拿基础分，难拿高分。",
            knowledgeIds: ["k1702", "k1801", "k1802"]
        )
    ]

    static let events: [GeoConcreteEvent] = [
        GeoConcreteEvent(
            id: "wind_landfall",
            title: "一阵夏季风登陆",
            subtitle: "从海洋水汽到迎风坡降雨",
            story: "把季风想成一辆满载水汽的车。它从海上出发，进大陆，遇山抬升，最后把雨卸在迎风坡。",
            examTag: "气候成因",
            icon: "wind",
            color: .apexBlue,
            steps: [
                GeoConcreteEventStep(id: "sea", event: "海洋升温，水汽装车", geoMeaning: "海陆热力差异改变气压场，风向和水汽来源开始变化。", knowledgeIds: ["k0501", "k0601"]),
                GeoConcreteEventStep(id: "land", event: "夏季风向大陆推进", geoMeaning: "大气环流决定水汽输送方向，不能只看离海远近。", knowledgeIds: ["k0601"]),
                GeoConcreteEventStep(id: "mountain", event: "遇到山地，被迫爬坡", geoMeaning: "迎风坡抬升冷却易降水，背风坡下沉增温更干。", knowledgeIds: ["k0601", "k0602"]),
                GeoConcreteEventStep(id: "exam", event: "图上出现寒流或副高", geoMeaning: "寒流降温减湿，副高下沉抑制降水，干旱机制成型。", knowledgeIds: ["k0601"])
            ],
            examSentence: "分析气候成因时，按纬度位置、大气环流、海陆位置、地形和洋流组织，写清水汽输送与抬升条件。"
        ),
        GeoConcreteEvent(
            id: "drop_to_sea",
            title: "一滴水从山顶到入海",
            subtitle: "流速、侵蚀、堆积、水文特征",
            story: "同一滴水，在山地像快递员赶路，在平原像游客散步。它的速度一变，地貌就跟着变。",
            examTag: "水文地貌",
            icon: "water.waves",
            color: .apexTeal,
            steps: [
                GeoConcreteEventStep(id: "upper", event: "上游坡陡，水跑得快", geoMeaning: "流速快、下切强，峡谷和侵蚀地貌更典型。", knowledgeIds: ["k0801"]),
                GeoConcreteEventStep(id: "fan", event: "出山口突然变平", geoMeaning: "坡度减小、流速下降，泥沙堆积形成冲积扇。", knowledgeIds: ["k0801"]),
                GeoConcreteEventStep(id: "plain", event: "下游弯来弯去", geoMeaning: "侧蚀和堆积增强，河漫滩、三角洲等地貌发育。", knowledgeIds: ["k0701", "k0801"]),
                GeoConcreteEventStep(id: "season", event: "雨季来了，水位上涨", geoMeaning: "补给类型和降水季节决定流量、汛期、水位变化。", knowledgeIds: ["k0701", "k0702"])
            ],
            examSentence: "河流题先分上中下游，再按流量、汛期、含沙量、结冰期、流速和地貌过程逐项作答。"
        ),
        GeoConcreteEvent(
            id: "sand_oasis",
            title: "一粒沙逼近绿洲",
            subtitle: "干旱区农业、荒漠化、因地制宜",
            story: "西北绿洲的主角不是作物，而是水。水够不够，决定了农业规模、产业方向和生态边界。",
            examTag: "区域发展",
            icon: "leaf",
            color: .apexEmerald,
            steps: [
                GeoConcreteEventStep(id: "dry", event: "降水少，蒸发强", geoMeaning: "干旱区水分是首要限制因素，不能只写光照优势。", knowledgeIds: ["k0601", "k1301"]),
                GeoConcreteEventStep(id: "farm", event: "农田想扩大", geoMeaning: "扩大灌溉面积会加剧水资源压力和土壤盐碱化风险。", knowledgeIds: ["k1101", "k1302"]),
                GeoConcreteEventStep(id: "save", event: "滴灌开始工作", geoMeaning: "节水技术、作物结构调整和水资源管理是核心措施。", knowledgeIds: ["k1302", "k1501"]),
                GeoConcreteEventStep(id: "brand", event: "葡萄变成品牌", geoMeaning: "利用光照和昼夜温差优势，延长加工、冷链、营销链条。", knowledgeIds: ["k1101", "k1201"])
            ],
            examSentence: "干旱区发展题要同时写优势、限制、节水措施、产业链延伸和生态保护。"
        ),
        GeoConcreteEvent(
            id: "factory_move",
            title: "一家工厂搬家",
            subtitle: "产业转移与区域协调",
            story: "工厂搬家不是任性换地址。成本、市场、交通、政策、技术分工一起推着产业链重新排队。",
            examTag: "产业区位",
            icon: "shippingbox.and.arrow.backward",
            color: .apexGold,
            steps: [
                GeoConcreteEventStep(id: "cost", event: "原产地成本升高", geoMeaning: "土地、劳动力、环境成本上升会推动生产环节外迁。", knowledgeIds: ["k1201", "k1202"]),
                GeoConcreteEventStep(id: "receive", event: "承接地修路建园区", geoMeaning: "交通、政策和基础设施改善提升承接能力。", knowledgeIds: ["k1201", "k1301"]),
                GeoConcreteEventStep(id: "split", event: "研发留下，制造外迁", geoMeaning: "区域分工形成，转出地升级，承接地增加就业和配套产业。", knowledgeIds: ["k1202"]),
                GeoConcreteEventStep(id: "risk", event: "污染也可能跟着走", geoMeaning: "评价题必须写利弊，并提出准入和环境治理要求。", knowledgeIds: ["k1302", "k1802"])
            ],
            examSentence: "产业转移评价要双向写：转出地升级与就业压力，承接地就业产业机会与环境风险。"
        ),
        GeoConcreteEvent(
            id: "city_grow",
            title: "一座城市长大",
            subtitle: "人口迁移、功能区、城市问题",
            story: "人流进来，商业区先热闹；工厂找交通和地价；住宅区跟着扩张。城市长大，其实是一张区位选择的动态地图。",
            examTag: "人口城市",
            icon: "building.2",
            color: .apexViolet,
            steps: [
                GeoConcreteEventStep(id: "people", event: "年轻人涌入", geoMeaning: "就业、收入、教育、医疗等拉力影响人口迁移。", knowledgeIds: ["k1001"]),
                GeoConcreteEventStep(id: "business", event: "商业区抢占中心", geoMeaning: "商业区看客流量、交通可达性和支付地价能力。", knowledgeIds: ["k1002"]),
                GeoConcreteEventStep(id: "industry", event: "工业区搬到边缘", geoMeaning: "工业区考虑地价、交通、环境影响和协作条件。", knowledgeIds: ["k1002", "k1201"]),
                GeoConcreteEventStep(id: "manage", event: "拥堵和污染出现", geoMeaning: "城市发展要优化空间结构、公共交通和生态治理。", knowledgeIds: ["k0901", "k1301"])
            ],
            examSentence: "城市题要把人口迁移、地价交通、功能分区和环境治理放在同一张图里分析。"
        )
    ]

    static let stops: [GeoWanderStop] = [
        GeoWanderStop(
            id: "monsoon",
            title: "季风快递站",
            subtitle: "风从哪来，雨就怎么讲",
            badge: "气候",
            icon: "cloud.sun.rain",
            color: .apexBlue,
            story: "想象水汽是一趟快递。夏季风把海洋水汽送进大陆，地形负责抬升签收；冬季风从内陆出发，干冷是它的默认备注。",
            quickQuestion: "为什么同样靠海，有的地方多雨，有的地方却很干？",
            playfulHint: "不要只看离海远近。先问风从哪里来，再看有没有山地抬升、寒流降温减湿。",
            knowledgeIds: ["k0601", "k0602", "k0501"],
            examMoves: ["气候成因按纬度、环流、海陆、地形、洋流五因子写。", "看到大陆西岸、寒流、副高，优先判断干旱机制。", "气候图先看最冷月温度，再看降水季节分配。"]
        ),
        GeoWanderStop(
            id: "river",
            title: "河流漂流瓶",
            subtitle: "一滴水的上中下游旅行",
            badge: "水文",
            icon: "water.waves",
            color: .apexTeal,
            story: "从山地出发时，它跑得快，爱侵蚀；到了平原，它慢下来，开始堆积。河流不是一条线，是一套会搬运、会塑形的系统。",
            quickQuestion: "为什么河流出山口容易形成冲积扇？",
            playfulHint: "关键词是坡度变缓、流速下降、搬不动了，所以泥沙开始堆积。",
            knowledgeIds: ["k0701", "k0702", "k0801"],
            examMoves: ["水文特征分流量、汛期、含沙量、结冰期、流速。", "地貌题按动力条件、外力作用、地貌结果写因果链。", "流域题上中下游分段，不要只写一个点。"]
        ),
        GeoWanderStop(
            id: "city",
            title: "城市选址咖啡馆",
            subtitle: "给一座城市找最舒服的位置",
            badge: "人文",
            icon: "building.2",
            color: .apexGold,
            story: "开店要看客流，建厂要看交通和成本，城市扩张还要看地价和环境。人文地理的快乐，就是给每个选择找到区位理由。",
            quickQuestion: "商业区为什么常在市中心或交通干道交会处？",
            playfulHint: "商业喜欢人流量和可达性。地价贵不是缺点，只要客流和收益撑得住。",
            knowledgeIds: ["k1001", "k1002", "k1201"],
            examMoves: ["区位题先分自然基础和社会经济条件。", "城市功能区看地价、交通、客流、环境要求。", "产业集聚写协作成本、信息交流、基础设施共享。"]
        ),
        GeoWanderStop(
            id: "oasis",
            title: "绿洲补给站",
            subtitle: "缺水地区也能写出高分措施",
            badge: "区域",
            icon: "leaf",
            color: .apexEmerald,
            story: "西北绿洲不是不能发展，而是每一步都要先问水够不够。光照、温差是优势，水资源和生态承载力是边界。",
            quickQuestion: "西北绿洲农业为什么不能只靠扩大面积提产？",
            playfulHint: "水是硬约束。高分答案要写节水、调结构、延链条、护生态。",
            knowledgeIds: ["k1101", "k1301", "k1302", "k1501"],
            examMoves: ["区域发展先定优势和限制，再写路径。", "措施题要针对问题，缺水就必须写节水和生态保护。", "因地制宜不是口号，要落到资源禀赋和承载力。"]
        )
    ]

    static let challenges: [GeoMiniChallenge] = [
        GeoMiniChallenge(id: "weather", title: "天气侦探", prompt: "给你一张气压图，先判断高低压，再推风向和降水。", icon: "wind", color: .apexBlue, tags: ["气压", "风向", "降水"]),
        GeoMiniChallenge(id: "contour", title: "等值线寻宝", prompt: "从线条疏密、弯曲和数值变化里找到山脊、山谷或异常点。", icon: "waveform.path.ecg", color: .apexViolet, tags: ["等值线", "读图", "图例"]),
        GeoMiniChallenge(id: "factory", title: "工厂搬家局", prompt: "判断一个企业为什么转移：成本、市场、交通、政策哪个最关键？", icon: "shippingbox.and.arrow.backward", color: .apexGold, tags: ["区位", "产业转移", "评价"]),
        GeoMiniChallenge(id: "answer", title: "三句成答案", prompt: "把一个材料点写成：地理术语 + 材料信息 + 结果影响。", icon: "text.append", color: .apexTeal, tags: ["综合题", "材料", "因果链"])
    ]
}

struct GeoKnowledgeDetailView: View {
    let point: KnowledgePoint

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    HStack {
                        TagChip(text: "\(point.grade.rawValue)级", color: .grade(point.grade))
                        TagChip(text: point.cardType.rawValue, color: .apexTeal)
                    }
                    Text(point.title)
                        .font(.title2.weight(.bold))
                    Text(point.detail)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .cardSurface()

                if !point.keywords.isEmpty {
                    VStack(alignment: .leading, spacing: Spacing.sm) {
                        SectionHeader(title: "触发词", systemImage: "tag", accent: .apexGold)
                        HStack {
                            ForEach(point.keywords, id: \.self) { keyword in
                                TagChip(text: keyword, color: .apexGold)
                            }
                        }
                    }
                    .cardSurface()
                }

                VStack(alignment: .leading, spacing: Spacing.sm) {
                    SectionHeader(title: "考场写法", systemImage: "text.append", accent: .apexTeal)
                    ForEach(point.sampleAnswerSentences, id: \.self) { line in
                        Label(line, systemImage: "checkmark.circle")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .cardSurface()

                if !point.commonTrapLines.isEmpty {
                    VStack(alignment: .leading, spacing: Spacing.sm) {
                        SectionHeader(title: "别掉坑", systemImage: "exclamationmark.triangle", accent: .apexDanger)
                        ForEach(point.commonTrapLines, id: \.self) { line in
                            Label(line, systemImage: "xmark.octagon")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .cardSurface()
                }
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("考点卡")
        .navigationBarTitleDisplayMode(.inline)
    }
}
