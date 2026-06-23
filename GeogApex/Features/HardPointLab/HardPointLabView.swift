import SwiftUI

struct HardPointLabView: View {
    private var totalKnowledgeCount: Int { MainLineData.allKnowledgePoints.count }
    private var sCount: Int { MainLineData.allKnowledgePoints.filter { $0.grade == .s }.count }
    private var missingKnowledgeIds: [String] {
        let covered = Set(HardPointLabData.hardPoints.flatMap(\.knowledgeIds))
        return MainLineData.allKnowledgePoints.map(\.id).filter { !covered.contains($0) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                    hero
                    learningPath
                    hardPointSelector
                    auditEntrances
                }
                .padding(Spacing.lg)
                .padding(.bottom, Spacing.xxl)
                .readableWidth()
            }
            .background(Color.apexBackground.ignoresSafeArea())
            .navigationTitle("难点讲透")
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack(alignment: .top, spacing: Spacing.md) {
                Image(systemName: "lightbulb.max.fill")
                    .font(.system(size: 34))
                    .foregroundColor(.white)
                    .frame(width: 58, height: 58)
                    .background(Color.white.opacity(0.18))
                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner, style: .continuous))
                VStack(alignment: .leading, spacing: 5) {
                    Text("高频难点讲清讲透")
                        .font(.title2.weight(.black))
                        .foregroundColor(.white)
                    Text("把高考地理最容易丢分的抽象题，拆成触发词、底层规律、答题骨架、易错点和关联考点。")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            HStack(spacing: Spacing.sm) {
                TagChip(text: "\(totalKnowledgeCount)考点", color: .white)
                TagChip(text: "S级 \(sCount)", color: .white)
                TagChip(text: "上架体检", color: .white)
            }
        }
        .padding(Spacing.lg)
        .background(
            LinearGradient(colors: [.apexLava, .apexGold, .apexTeal],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: Radius.hero, style: .continuous))
    }

    private var learningPath: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "推荐使用路径", systemImage: "point.topleft.down.curvedto.point.bottomright.up", accent: .apexBlue)
            HStack(spacing: Spacing.sm) {
                pathStep("1", "选难点", "target", .apexLava)
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.bold))
                    .foregroundColor(.secondary)
                pathStep("2", "看规律", "lightbulb.max", .apexGold)
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.bold))
                    .foregroundColor(.secondary)
                pathStep("3", "接考点", "link", .apexTeal)
            }
        }
        .cardSurface()
    }

    private func pathStep(_ mark: String, _ title: String, _ icon: String, _ color: Color) -> some View {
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

    private var hardPointSelector: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "最常考难点", systemImage: "target", accent: .apexLava)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 165), spacing: Spacing.md)], spacing: Spacing.md) {
                ForEach(HardPointLabData.hardPoints) { point in
                    NavigationLink {
                        HardPointDetailView(point: point)
                    } label: {
                        VStack(alignment: .leading, spacing: Spacing.sm) {
                            HStack {
                                Image(systemName: point.icon)
                                    .foregroundColor(point.color)
                                Spacer()
                                TagChip(text: point.examScene, color: point.color)
                            }
                            Text(point.title)
                                .font(AppFont.cardTitle)
                                .foregroundColor(.primary)
                                .lineLimit(2)
                            Text(point.coreLaw)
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

    private var auditEntrances: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "覆盖与上架", systemImage: "checklist.checked", accent: .apexBlue)
            HStack(spacing: Spacing.md) {
                stat("\(MainLineData.nodes.count)", "主线关卡", .apexBlue)
                stat("\(totalKnowledgeCount)", "知识点", .apexTeal)
                stat("\(sCount)", "S级重点", .apexRed)
            }
            NavigationLink {
                CoverageAuditDetailView()
            } label: {
                auditRow(icon: "checklist.checked",
                         title: "知识点 List 与遗漏检查",
                         subtitle: missingKnowledgeIds.isEmpty ? "当前难点专题已覆盖全部主线考点" : "还有 \(missingKnowledgeIds.count) 个考点待覆盖",
                         color: missingKnowledgeIds.isEmpty ? .apexEmerald : .apexDanger)
            }
            .buttonStyle(.plain)

            NavigationLink {
                LaunchChecklistDetailView()
            } label: {
                auditRow(icon: "shippingbox",
                         title: "离上架还要补什么",
                         subtitle: "素材、隐私、题库、真机测试分项检查",
                         color: .apexViolet)
            }
            .buttonStyle(.plain)
        }
        .cardSurface()
    }

    private func stat(_ value: String, _ label: String, _ color: Color) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(value)
                .font(AppFont.stat(22))
                .foregroundColor(color)
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func auditRow(icon: String, title: String, subtitle: String, color: Color) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
                .frame(width: 42, height: 42)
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
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
    }
}

private struct FlowTagRow: View {
    let points: [KnowledgePoint]

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 96), spacing: Spacing.xs)], spacing: Spacing.xs) {
            ForEach(points) { point in
                HStack(spacing: 4) {
                    Circle()
                        .fill(Color.grade(point.grade))
                        .frame(width: 6, height: 6)
                    Text(point.title)
                        .font(.caption2.weight(.semibold))
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
}

struct HardPointDetailView: View {
    let point: HardPoint
    private var choiceQuestions: [GeographyQuestion] { PracticeLinker.choiceQuestions(knowledgeIds: point.knowledgeIds) }
    private var subjectiveQuestions: [SubjectiveQuestion] { PracticeLinker.subjectiveQuestions(knowledgeIds: point.knowledgeIds) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                detailHero(title: point.title,
                           subtitle: point.coreLaw,
                           icon: point.icon,
                           color: point.color)
                insightBlock("为什么难", icon: "questionmark.circle", color: .apexGold, lines: [point.whyHard])
                insightBlock("讲透路径", icon: "list.number", color: point.color, lines: point.teachThrough)
                insightBlock("考场骨架", icon: "text.append", color: .apexEmerald, lines: point.answerFrame)
                insightBlock("高频失分", icon: "exclamationmark.triangle", color: .apexDanger, lines: point.traps)
                knowledgeLinks(ids: point.knowledgeIds, color: point.color)
                ToolPracticeBlock(title: "讲完就练",
                                  accent: point.color,
                                  choiceQuestions: choiceQuestions,
                                  subjectiveQuestions: subjectiveQuestions)
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle(point.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func insightBlock(_ title: String, icon: String, color: Color, lines: [String]) -> some View {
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
}

struct CoverageAuditDetailView: View {
    private var missingKnowledgeIds: [String] {
        let covered = Set(HardPointLabData.hardPoints.flatMap(\.knowledgeIds))
        return MainLineData.allKnowledgePoints.map(\.id).filter { !covered.contains($0) }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                detailHero(title: "知识点 List 与遗漏检查",
                           subtitle: missingKnowledgeIds.isEmpty ? "当前难点专题已覆盖全部主线考点。" : "仍有主线考点未被专题覆盖，需要补充。",
                           icon: "checklist.checked",
                           color: missingKnowledgeIds.isEmpty ? .apexEmerald : .apexDanger)

                ForEach(Stage.allCases) { stage in
                    VStack(alignment: .leading, spacing: Spacing.md) {
                        SectionHeader(title: stage.title, systemImage: "map", accent: stage.color)
                        ForEach(MainLineData.nodes.filter { $0.stage == stage }) { node in
                            VStack(alignment: .leading, spacing: Spacing.xs) {
                                HStack {
                                    Text(node.title)
                                        .font(AppFont.cardTitle)
                                    Spacer()
                                    TagChip(text: "\(node.knowledgePoints.count)点", color: node.stage.color)
                                }
                                FlowTagRow(points: node.knowledgePoints)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    .cardSurface()
                }

                textBlock("当前覆盖结论",
                          icon: missingKnowledgeIds.isEmpty ? "checkmark.seal" : "exclamationmark.triangle",
                          color: missingKnowledgeIds.isEmpty ? .apexEmerald : .apexDanger,
                          text: missingKnowledgeIds.isEmpty ? "难点讲透板块已覆盖当前主线全部知识点。下一步应继续补真实高考题型、地图素材和专项讲解深度。" : "还有 \(missingKnowledgeIds.count) 个主线知识点未被难点专题覆盖：\(missingKnowledgeIds.joined(separator: "、"))")
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("覆盖检查")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct LaunchChecklistDetailView: View {
    private var authoredChoiceCount: Int { AuthoredQuestionData.all.count }
    private var authoredSubjectiveCount: Int { AuthoredSubjectiveQuestionData.all.count }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                detailHero(title: "上架前体检",
                           subtitle: "把内容、素材、隐私、内购、真机测试分开检查，避免临上架才发现缺口。",
                           icon: "shippingbox",
                           color: .apexViolet)
                VStack(alignment: .leading, spacing: Spacing.md) {
                    ForEach(HardPointLabData.launchItems) { item in
                        HStack(alignment: .top, spacing: Spacing.md) {
                            Image(systemName: item.status.icon)
                                .foregroundColor(item.status.color)
                                .frame(width: 24)
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text(item.title)
                                        .font(AppFont.cardTitle)
                                    TagChip(text: item.status.title, color: item.status.color)
                                }
                                Text(item.detail)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            Spacer(minLength: 0)
                        }
                        .padding(.vertical, 4)
                    }
                }
                .cardSurface()
                textBlock("题库规模",
                          icon: "questionmark.circle",
                          color: .apexBlue,
                          text: "当前手写选择题 \(authoredChoiceCount) 道、手写主观题 \(authoredSubjectiveCount) 道，生成题可兜底，但上架前建议继续补真实材料化题组和地图题。")
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("上架体检")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct HardPoint: Identifiable {
    let id: String
    let title: String
    let examScene: String
    let whyHard: String
    let coreLaw: String
    let icon: String
    let color: Color
    let teachThrough: [String]
    let answerFrame: [String]
    let traps: [String]
    let knowledgeIds: [String]
}

struct LaunchAuditItem: Identifiable {
    let id: String
    let title: String
    let detail: String
    let status: LaunchAuditStatus
}

enum LaunchAuditStatus {
    case ready
    case improve
    case missing

    var title: String {
        switch self {
        case .ready: return "基本完成"
        case .improve: return "需增强"
        case .missing: return "待补齐"
        }
    }

    var icon: String {
        switch self {
        case .ready: return "checkmark.seal.fill"
        case .improve: return "wrench.and.screwdriver.fill"
        case .missing: return "exclamationmark.triangle.fill"
        }
    }

    var color: Color {
        switch self {
        case .ready: return .apexEmerald
        case .improve: return .apexGold
        case .missing: return .apexDanger
        }
    }
}

enum HardPointLabData {
    static let hardPoints: [HardPoint] = [
        HardPoint(
            id: "earth_time",
            title: "地球运动与时间计算",
            examScene: "硬计算",
            whyHard: "抽象在三维空间和时间换算叠加，学生容易把晨昏线、昼夜长短、日期变化混成一团。",
            coreLaw: "地球运动题先定太阳直射点，再定昼夜长短和地方时，最后处理日期边界。顺序错了，计算就容易全错。",
            icon: "sun.max",
            color: .apexGold,
            teachThrough: [
                "把太阳直射点当作总开关：它在哪个半球，哪个半球昼长夜短。",
                "地方时只看经度差：东早西晚，经度差 15 度对应 1 小时。",
                "遇到日期题再看 0 时经线和国际日界线，不要提前乱改日期。"
            ],
            answerFrame: [
                "直射点位于……，因此……半球昼长夜短。",
                "两地经度差为……，地方时相差……小时，东侧时间更早。",
                "跨越……日期界线后，日期应加一天或减一天。"
            ],
            traps: [
                "把东经西经和东西方向混用。",
                "只算时间不判断日期。",
                "南北半球季节反读失败。"
            ],
            knowledgeIds: ["k0401", "k0402"]
        ),
        HardPoint(
            id: "climate_system",
            title: "气候成因与气候图",
            examScene: "高频核心",
            whyHard: "气候题看似背类型，实际考水热组合、环流控制、地形抬升、洋流影响和季节反读。",
            coreLaw: "气候成因永远按纬度、环流、海陆、地形、洋流五因子排查；气候图先定温度带，再定降水季节。",
            icon: "cloud.sun.rain",
            color: .apexBlue,
            teachThrough: [
                "纬度先定热量，大气环流定降水机制，海陆位置定水汽来源。",
                "地形负责抬升或阻挡，洋流负责增温增湿或降温减湿。",
                "气候图看最冷月温度、年降水量和降水季节分配。"
            ],
            answerFrame: [
                "受……纬度位置影响，热量条件表现为……。",
                "受……气压带风带或季风影响，降水集中在……。",
                "地形或洋流使当地……，进一步强化……特征。"
            ],
            traps: [
                "只写纬度，不写环流和水汽。",
                "看到靠海就默认多雨，忽略离岸风、寒流和副高。",
                "南半球气候图月份峰值没有反读。"
            ],
            knowledgeIds: ["k0501", "k0502", "k0601", "k0602"]
        ),
        HardPoint(
            id: "water_landform",
            title: "河流水文与地貌过程",
            examScene: "过程链",
            whyHard: "学生常背水文特征名词，却不会把补给、流速、侵蚀、搬运、堆积连成因果。",
            coreLaw: "河流题先分补给和季节，再分上中下游；地貌题抓动力变化，动力强侵蚀搬运，动力弱堆积。",
            icon: "water.waves",
            color: .apexTeal,
            teachThrough: [
                "补给类型决定流量和汛期：雨水看降水，融水看气温。",
                "上游坡陡流速快，下切侵蚀强；出山口坡度变缓，泥沙堆积。",
                "下游流速慢、侧蚀和堆积明显，易形成河漫滩、三角洲。"
            ],
            answerFrame: [
                "该河流主要受……补给，流量在……季节较大。",
                "上游因……，以下切侵蚀为主；下游因……，以堆积为主。",
                "地貌形成过程为……侵蚀或搬运后，在……处堆积形成。"
            ],
            traps: [
                "水文特征和水系特征混淆。",
                "只写冲积扇名称，不写流速下降和泥沙堆积。",
                "忽略结冰期、含沙量和水位季节变化。"
            ],
            knowledgeIds: ["k0701", "k0702", "k0801", "k0802", "k1401", "k1402"]
        ),
        HardPoint(
            id: "environment_linkage",
            title: "整体性、差异性与生态治理",
            examScene: "综合分析",
            whyHard: "难在不是单知识点，而是气候、水文、土壤、植被、地貌和人类活动互相牵动。",
            coreLaw: "整体性看一个要素变化引起连锁反应，差异性看热量、水分、海拔主导的空间分异。",
            icon: "leaf",
            color: .apexEmerald,
            teachThrough: [
                "整体性按气候、水文、土壤、植被、地貌逐项联动。",
                "纬度地带性主导因素是热量，干湿度地带性主导因素是水分。",
                "垂直分异受海拔、坡向、基带和水热组合共同影响。"
            ],
            answerFrame: [
                "由于……变化，引起水分或热量条件改变，进而影响……。",
                "该地分异主要受……控制，表现为……。",
                "治理应从工程措施、生物措施和管理措施协同入手。"
            ],
            traps: [
                "把整体性写成空话，没有要素联动。",
                "把垂直带谱简单等同于纬度地带性。",
                "生态措施不针对问题。"
            ],
            knowledgeIds: ["k0901", "k0902", "k1302", "k1501"]
        ),
        HardPoint(
            id: "population_city",
            title: "人口迁移与城市空间",
            examScene: "人文模型",
            whyHard: "人口和城市题材料变化多，但底层都是推拉力、地价、交通、客流和环境约束。",
            coreLaw: "人口迁移看推拉力，城市功能区看付租能力和区位需求，城市问题看空间结构和公共服务。",
            icon: "building.2",
            color: .apexViolet,
            teachThrough: [
                "人口迁移从就业、收入、教育、医疗、生态、政策和家庭因素分析。",
                "商业区追求客流和可达性，工业区重视交通、地价和环境影响。",
                "城市治理要对应拥堵、污染、住房、公共服务和生态空间。"
            ],
            answerFrame: [
                "人口流入主要受……拉力影响，同时原居住地存在……推力。",
                "该功能区布局在……，有利于……，但也可能带来……。",
                "应通过优化空间结构、发展公共交通和完善公共服务缓解问题。"
            ],
            traps: [
                "把人口迁移原因只写成就业。",
                "商业区、工业区、住宅区区位逻辑混用。",
                "城市问题只写现象，不写治理路径。"
            ],
            knowledgeIds: ["k1001", "k1002"]
        ),
        HardPoint(
            id: "location_industry",
            title: "农业工业区位与产业转移",
            examScene: "必考区位",
            whyHard: "区位因素多，学生容易罗列模板，不会判断主导因素和题目要求的利弊方向。",
            coreLaw: "区位题用自然基础加社会经济矩阵，产业转移题用成本、市场、政策、分工和环境风险解释。",
            icon: "shippingbox.and.arrow.backward",
            color: .apexGold,
            teachThrough: [
                "农业区位先看气候、地形、土壤、水源，再看市场、交通、技术和政策。",
                "工业区位先看原料、能源、市场、交通、劳动力、技术、土地和环境。",
                "产业转移要同时分析转出地和承接地的利弊。"
            ],
            answerFrame: [
                "自然条件方面，……有利或不利于……。",
                "社会经济条件方面，……提高效率或降低成本。",
                "产业转移使转出地……，承接地……，但需防范……。"
            ],
            traps: [
                "所有区位题都写一套模板，不抓主导因素。",
                "只写经济收益，不写环境和可持续。",
                "只分析承接地，漏掉转出地。"
            ],
            knowledgeIds: ["k1101", "k1102", "k1201", "k1202"]
        ),
        HardPoint(
            id: "region_security",
            title: "区域发展、资源安全与人地协调",
            examScene: "压轴综合",
            whyHard: "区域题最像开放题，但评分仍看优势、限制、路径、影响、措施是否分层对应。",
            coreLaw: "区域发展先定资源禀赋和生态约束，再定产业路径；资源安全看供需、效率、替代、调配和风险。",
            icon: "point.3.connected.trianglepath.dotted",
            color: .apexEmerald,
            teachThrough: [
                "区域发展先写优势和限制，不要直接跳到措施。",
                "因地制宜要落在资源禀赋、产业基础和生态承载力上。",
                "资源安全题从供给、需求、调配、替代、效率和国际风险拆。"
            ],
            answerFrame: [
                "该区域优势是……，限制是……，发展方向应为……。",
                "措施应包括……，并兼顾生态保护和资源承载力。",
                "资源安全可通过提高效率、优化结构、加强调配和拓展来源保障。"
            ],
            traps: [
                "把因地制宜写成口号。",
                "措施和问题不对应。",
                "资源题只写开采，不写节约、替代和风险。"
            ],
            knowledgeIds: ["k1301", "k1302", "k1501", "k1502"]
        ),
        HardPoint(
            id: "map_answer",
            title: "地图图表判读与综合题表达",
            examScene: "冲刺提分",
            whyHard: "很多学生知识会背，但图表信息读错、材料限定漏掉、答案没有关键词和因果链。",
            coreLaw: "图表先读规则，答案再分层表达。高分答案必须同时有术语、材料、因果和限定。",
            icon: "chart.xyaxis.line",
            color: .apexBlue,
            teachThrough: [
                "等值线先看数值，再看疏密、弯曲、闭合和异常。",
                "统计图先看标题、图例、单位、坐标轴，再看趋势和结构。",
                "综合题按审设问、切材料、调模板、回材料四步写。"
            ],
            answerFrame: [
                "图示显示……，说明……，原因可能是……。",
                "从……角度看，材料中的……表明……，因此……。",
                "措施题用问题对应措施，评价题用利弊并列。"
            ],
            traps: [
                "不看单位和图例。",
                "用常识覆盖材料限定。",
                "答案堆模板，不回扣材料。"
            ],
            knowledgeIds: ["k0101", "k0102", "k0201", "k0202", "k0301", "k0302", "k1601", "k1602", "k1701", "k1702", "k1801", "k1802"]
        )
    ]

    static let launchItems: [LaunchAuditItem] = [
        LaunchAuditItem(id: "coverage", title: "知识主线与考点覆盖", detail: "已覆盖初中基础、必修1/2、选择性必修1/2/3、中国分区、世界分区和冲刺方法共 48 关 96 个知识点，每个知识点都有真实手写深讲（非通用兜底）、选择题、综合题和记忆卡关联；澳大利亚/俄罗斯等少数世界区域案例仍可在后续补充。", status: .ready),
        LaunchAuditItem(id: "hard_points", title: "高频难点深讲", detail: "8 个难点专题保留，96 个知识点已全部配齐结构化深讲（必背原文/白话理解/答题模板/易混辨析/材料触发/高分答案句/扣分提醒/默写清单），后续可继续扩展逐屏动画和更多例题精讲。", status: .ready),
        LaunchAuditItem(id: "authored_bank", title: "真实材料化题库", detail: "已退役模板生成的兜底题库，选择题和综合题全部为手写原创，且每个知识点选择题数量达到 S 级≥3 道、A 级≥2 道下限；8 个 Boss 双解案例材料也已从共享占位文本改为真实具体案例。", status: .ready),
        LaunchAuditItem(id: "visual_assets", title: "地图与图表素材", detail: "已新增 GeoDiagram 矢量示意图组件（等值线图、气候图、热力环流图），不含真实国界规避地图审图风险；目前只在少量题目中接入，需要继续铺开到更多高价值题目。", status: .improve),
        LaunchAuditItem(id: "privacy", title: "隐私与上架材料", detail: "PrivacyInfo.xcprivacy 已添加（应用不收集任何数据），隐私政策/用户协议/内购说明已在应用内（更多 > 关于）和 docs/ 网页版（参照同系列项目结构）双端定稿；docs/ 推送并启用 GitHub Pages 后即可作为 App Store Connect 的隐私政策网址。App Store 截图、预览视频和隐私问卷仍需另外准备。", status: .improve),
        LaunchAuditItem(id: "qa", title: "真机与审核测试", detail: "已有单元测试，且测试已收紧到强制每个知识点的选择题下限和深讲覆盖。上架前仍需真机适配、深浅色检查、离线可用检查、内购沙盒验证和无障碍字体检查。", status: .improve)
    ]
}
