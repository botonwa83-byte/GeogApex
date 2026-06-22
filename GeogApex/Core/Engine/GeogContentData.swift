import Foundation

enum QuestionBank {
    static let generated: [GeographyQuestion] = MainLineData.nodes.flatMap { node in
        node.knowledgePoints.flatMap { point in
            (0..<questionCount(for: point.grade)).map { index in
                GeographyQuestion(id: "q_\(node.id)_\(point.id)_\(index)",
                                  nodeId: node.id,
                                  knowledgeId: point.id,
                                  topic: node.topic,
                                  stage: node.stage,
                                  prompt: generatedPrompt(point: point, node: node, variant: index),
                                  options: generatedOptions(point: point, node: node, variant: index),
                                  answerIndex: 0,
                                  explanation: generatedExplanation(point: point, node: node, variant: index),
                                  trapTags: generatedTrapTags(point: point, node: node, variant: index),
                                  weapon: node.weaponUnlocked)
            }
        }
    }

    static var all: [GeographyQuestion] { AuthoredQuestionData.all + generated }

    static func question(id: String) -> GeographyQuestion? {
        all.first { $0.id == id }
    }

    static func questions(nodeId: String) -> [GeographyQuestion] {
        all.filter { $0.nodeId == nodeId }
    }

    static func questionCount(for grade: ImportanceGrade) -> Int {
        switch grade {
        case .s: return 3
        case .a: return 2
        case .b, .c: return 1
        }
    }

    static func premiumExplanation(for question: GeographyQuestion) -> String {
        guard let point = MainLineData.knowledge(id: question.knowledgeId),
              let node = MainLineData.node(id: question.nodeId) else {
            return question.explanation
        }

        let correct = question.options.indices.contains(question.answerIndex) ? question.options[question.answerIndex] : "正确选项"
        let answerLetter = question.options.indices.contains(question.answerIndex)
            ? String(UnicodeScalar(65 + question.answerIndex)!)
            : "?"
        let trigger = point.keywords.first ?? point.title
        return [
            "明确答案：\(answerLetter)。\(correct)",
            "秒判口令：看到“\(trigger)”先调 \(point.title)，不要先凭常识下结论。",
            "为什么选：\(correct)。\(question.explanation)",
            "为什么错：其余选项通常错在忽略图例/单位、偷换区域背景、把单因素当成完整因果，或使用“必然、所有、唯一”这类绝对化判断。",
            "高分迁移：本题属于“\(node.title)”链条，考场上按“定位材料 -> 抓触发词 -> 写因果/限制 -> 回扣设问”处理。"
        ].joined(separator: "\n")
    }

    private static func generatedPrompt(point: KnowledgePoint, node: LearningNode, variant: Int) -> String {
        switch variant % 3 {
        case 0:
            return "材料出现“\(point.keywords.first ?? point.title)”信息时，判断\(point.title)最应优先抓住哪一点？"
        case 1:
            return "关于\(point.title)的高考判读，下列哪项最容易成为正确推理的依据？"
        default:
            return "某题考查\(node.title)，需要调用\(point.title)。下列作答思路最稳妥的是？"
        }
    }

    private static func generatedOptions(point: KnowledgePoint, node: LearningNode, variant: Int) -> [String] {
        switch variant % 3 {
        case 0:
            return [
                "先识别\(point.keywords.first ?? point.title)等触发词，再结合材料限定分析。",
                "看到相关地名即可直接套用熟悉结论，不必读图例和材料。",
                "只从单一因素解释即可，综合题无需写因果过程。",
                "区域差异通常不影响答案，可以使用同一发展模式。"
            ]
        case 1:
            return [
                point.detail,
                "所有地理现象都只受自然条件影响，人类活动可忽略。",
                "图表题只看曲线形状，不需要看单位、图例和坐标轴。",
                "措施题越宏观越好，不必对应材料中的具体问题。"
            ]
        default:
            return [
                "按“定位区域与题型 -> 提取关键要素 -> 写清因果链 -> 回扣材料”组织答案。",
                "先背完整模板，再尽量不引用材料，避免被材料限制。",
                "优先写结论，形成条件和中间过程可以省略。",
                "只写优势，不写限制和风险，答案更简洁。"
            ]
        }
    }

    private static func generatedExplanation(point: KnowledgePoint, node: LearningNode, variant: Int) -> String {
        switch variant % 3 {
        case 0:
            return "\(point.title)要先看触发词和材料限定，再放入\(node.title)的题型背景中判断。\(point.detail) 选项若跳过材料、只凭常识或单一因素判断，通常就是陷阱。"
        case 1:
            return "\(point.detail) 高考不只考记忆，还考能否把这句话转成读图、定位和因果判断。"
        default:
            return "高分答案不能只背结论，要把\(point.title)写成材料信息、地理术语和因果链；如果设问是评价或措施，还要补限制、风险和可执行路径。"
        }
    }

    private static func generatedTrapTags(point: KnowledgePoint, node: LearningNode, variant: Int) -> [String] {
        let base = point.commonTrapLines
        if !base.isEmpty { return base }
        switch variant % 3 {
        case 0: return ["材料限定"]
        case 1: return ["图例单位"]
        default: return ["空套模板"]
        }
    }
}

enum SubjectiveQuestionData {
    static let generated: [SubjectiveQuestion] = MainLineData.nodes.flatMap { node in
        node.knowledgePoints.map { point in
            SubjectiveQuestion(id: "sq_\(node.id)_\(point.id)",
                               nodeId: node.id,
                               knowledgeId: point.id,
                               grade: point.grade,
                               questionType: generatedType(for: point),
                               score: generatedScore(for: point.grade),
                               material: generatedMaterial(point: point, node: node),
                               prompt: generatedPrompt(point: point),
                               answerPoints: generatedAnswerPoints(point: point, node: node),
                               diagnostics: generatedDiagnostics(point: point))
        }
    }

    static var all: [SubjectiveQuestion] { AuthoredSubjectiveQuestionData.all.map { enhanced($0) } + generated }

    static func questions(knowledgeId: String) -> [SubjectiveQuestion] {
        all.filter { $0.knowledgeId == knowledgeId }
    }

    static func enhanced(_ question: SubjectiveQuestion, score: Int? = nil) -> SubjectiveQuestion {
        let answerPoints = question.answerPoints.enumerated().map { index, point in
            if point.contains("采分点") || point.contains("高分句") || point.contains("材料") {
                return point
            }
            return "采分点\(index + 1)：\(point)"
        }
        let enrichedAnswers = answerPoints.contains { $0.contains("高分句") }
            ? answerPoints
            : answerPoints + ["高分句：先引用材料中的区域、图表或关键词，再用地理术语写清因果链，最后回扣设问限定。"]

        var diagnostics = question.diagnostics
        if !diagnostics.contains(where: { $0.contains("材料") || $0.contains("图例") || $0.contains("单位") }) {
            diagnostics.insert("是否贴材料、读图例和单位，而不是空套模板", at: 0)
        }

        return SubjectiveQuestion(id: question.id,
                                  nodeId: question.nodeId,
                                  knowledgeId: question.knowledgeId,
                                  grade: question.grade,
                                  questionType: question.questionType,
                                  score: score ?? question.score,
                                  material: question.material,
                                  prompt: question.prompt,
                                  answerPoints: enrichedAnswers,
                                  diagnostics: diagnostics)
    }

    private static func generatedType(for point: KnowledgePoint) -> SubjectiveQuestionType {
        switch point.cardType {
        case .formula, .process: return .cause
        case .template: return point.grade == .s ? .measure : .evaluation
        case .map: return .comparison
        case .boundary: return .evaluation
        }
    }

    private static func generatedScore(for grade: ImportanceGrade) -> Int {
        switch grade {
        case .s: return 14
        case .a: return 12
        case .b, .c: return 10
        }
    }

    private static func generatedMaterial(point: KnowledgePoint, node: LearningNode) -> String {
        let triggerText = point.keywords.isEmpty ? point.title : point.keywords.joined(separator: "、")
        return "材料给出某区域的位置图、统计图和文字说明，其中反复出现“\(triggerText)”等信号；图中还呈现自然条件、人类活动或区域发展路径的变化。该题要求把\(node.title)中的知识迁移到具体材料。"
    }

    private static func generatedPrompt(point: KnowledgePoint) -> String {
        switch generatedType(for: point) {
        case .cause:
            return "结合材料，分析与\(point.title)有关地理现象的形成过程。"
        case .measure:
            return "结合材料，提出利用\(point.title)解决区域问题的高分措施。"
        case .impact:
            return "结合材料，说明\(point.title)对区域发展的影响。"
        case .evaluation:
            return "结合材料，评价与\(point.title)有关做法的合理性与风险。"
        case .comparison:
            return "结合材料，比较不同区域或时段在\(point.title)上的差异，并说明依据。"
        }
    }

    private static func generatedAnswerPoints(point: KnowledgePoint, node: LearningNode) -> [String] {
        let trigger = point.keywords.first ?? point.title
        let type = generatedType(for: point)
        let opener: String
        switch type {
        case .cause:
            opener = "采分点1：先定位\(node.topic.name)背景，指出材料中的“\(trigger)”是触发信号。"
        case .measure:
            opener = "采分点1：措施必须针对材料问题，不能只写“加强管理、合理规划”这类空话。"
        case .impact:
            opener = "采分点1：影响题先分有利/不利、短期/长期或自然/人文两个方向。"
        case .evaluation:
            opener = "采分点1：先亮明合理性，再写限制与风险，形成利弊兼顾。"
        case .comparison:
            opener = "采分点1：比较题必须同指标、同时间口径，先说差异再解释原因。"
        }

        return [
            opener,
            "采分点2：调用\(point.title)的核心原理：\(point.detail)",
            "采分点3：把材料信息写进因果链，表达为“由于……条件，经过……过程，导致……结果”。",
            "高分句：从“\(trigger)”看，该区域的\(point.title)不是孤立现象，而是受位置、过程和人类活动共同影响，应回扣图表信息具体说明。",
            "压轴提醒：若设问出现评价、措施、可持续，必须补上限制因素、生态约束或优化方向。"
        ]
    }

    private static func generatedDiagnostics(point: KnowledgePoint) -> [String] {
        [
            "是否先读图例、单位、方向、时间和区域位置",
            "是否把“\(point.keywords.first ?? point.title)”写成材料落点",
            "是否有地理术语 + 因果过程 + 结果影响",
            "是否避免空套模板，至少引用一个材料信息",
            "是否补充限制、风险或反向条件"
        ]
    }
}

enum MemoryData {
    static let all: [MemoryCard] = MainLineData.allKnowledgePoints.map { point in
        MemoryCard(id: "mc_\(point.id)",
                   knowledgeId: point.id,
                   type: point.cardType,
                   grade: point.grade,
                   front: point.title,
                   back: point.detail,
                   mode: point.grade == .s ? .apply : .recognize)
    }

    static func highWeight(limit: Int) -> [MemoryCard] {
        Array(all.sorted { $0.grade > $1.grade }.prefix(limit))
    }

    static func cards(type: MemoryCardType) -> [MemoryCard] {
        all.filter { $0.type == type }
    }
}

enum ConceptGraphData {
    static let nodes: [ConceptNode] = [
        ConceptNode(id: "c_map", title: "空间定位", subtitle: "经纬度、海陆位置、区域轮廓", grade: .s, topic: .juniorEarthMap, triggerWords: ["经纬度", "位置", "比例尺"]),
        ConceptNode(id: "c_climate", title: "气候成因", subtitle: "纬度、环流、海陆、地形、洋流", grade: .s, topic: .atmosphere, triggerWords: ["气温", "降水", "季风"]),
        ConceptNode(id: "c_water", title: "水文地貌", subtitle: "补给、侵蚀、搬运、堆积", grade: .s, topic: .hydrologyLandform, triggerWords: ["流量", "汛期", "冲积扇"]),
        ConceptNode(id: "c_location", title: "区位分析", subtitle: "自然基础与社会经济效率", grade: .s, topic: .industryTransport, triggerWords: ["农业", "工业", "交通"]),
        ConceptNode(id: "c_region", title: "区域发展", subtitle: "优势、限制、路径、生态约束", grade: .s, topic: .regionalDevelopment, triggerWords: ["流域", "城市群", "因地制宜"]),
        ConceptNode(id: "c_answer", title: "综合题表达", subtitle: "题型、材料、模板、区域限定", grade: .s, topic: .sprint, triggerWords: ["分析", "评价", "措施"])
    ]

    static let edges: [ConceptEdge] = [
        ConceptEdge(id: "e_map_climate", from: "c_map", to: "c_climate", relation: "位置决定热量、水分和环流背景"),
        ConceptEdge(id: "e_climate_water", from: "c_climate", to: "c_water", relation: "降水与气温影响河流补给和地貌过程"),
        ConceptEdge(id: "e_water_region", from: "c_water", to: "c_region", relation: "流域开发必须统筹水文、灾害与生态"),
        ConceptEdge(id: "e_location_region", from: "c_location", to: "c_region", relation: "产业区位塑造区域发展路径"),
        ConceptEdge(id: "e_region_answer", from: "c_region", to: "c_answer", relation: "综合题要把区域特征写进答案")
    ]

    static func related(to id: String) -> [ConceptEdge] {
        edges.filter { $0.from == id || $0.to == id }
    }

    static func concept(id: String) -> ConceptNode? {
        nodes.first { $0.id == id }
    }
}

enum WeaponGuideData {
    static let all: [WeaponGuide] = GeographyWeapon.allCases.map { weapon in
        WeaponGuide(weapon: weapon,
                    tagline: tagline(for: weapon),
                    whenToUse: whenToUse(for: weapon),
                    steps: steps(for: weapon),
                    exampleCaseId: "case_\(weapon.rawValue)")
    }

    static func guide(for weapon: GeographyWeapon) -> WeaponGuide? {
        all.first { $0.weapon == weapon }
    }

    private static func tagline(for weapon: GeographyWeapon) -> String {
        switch weapon {
        case .coordinateLocator: return "先定位置，后谈原因"
        case .scaleCompass: return "方向距离不丢基础分"
        case .isolineDecoder: return "读数值、看疏密、判弯曲"
        case .earthMovementClock: return "时间和昼夜按太阳直射点推"
        case .climateCauseChain: return "五因子拆气候"
        case .weatherSystemSketch: return "气压风向降水画成链"
        case .riverFeatureMatrix: return "水文特征逐项得分"
        case .landformProcessChain: return "过程决定地貌形态"
        case .regionLocator: return "经纬海陆特征四步定位"
        case .locationFactorMatrix: return "自然基础加社会经济效率"
        case .industryChain: return "成本市场技术政策联动"
        case .urbanPopulationModel: return "人口城市看推拉力和功能分区"
        case .humanLandCoordination: return "开发保护一起写"
        case .chartTrapFilter: return "单位图例异常点先排雷"
        case .materialSlicer: return "一句材料切一个得分点"
        case .answerTemplate: return "模板必须贴材料"
        case .disasterChainAnalysis: return "致灾因子孕灾环境承灾体防御一条链"
        case .oceanCurrentModel: return "中低纬顺逆分明，渔场要看交汇"
        }
    }

    private static func whenToUse(for weapon: GeographyWeapon) -> [String] {
        ["题干出现\(weapon.name)相关图表或材料", "选项存在因果链、区域限定或图表单位差异", "综合题需要快速组织得分角度"]
    }

    private static func steps(for weapon: GeographyWeapon) -> [String] {
        ["读设问，确定题型", "读图例、单位、位置和材料关键词", "按自然/人文/区域限定列角度", "写出因果链并回扣材料"]
    }
}
