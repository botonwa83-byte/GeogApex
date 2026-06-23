import Foundation

enum QuestionBank {
    static var all: [GeographyQuestion] { AuthoredQuestionData.all }

    static func question(id: String) -> GeographyQuestion? {
        all.first { $0.id == id }
    }

    static func questions(nodeId: String) -> [GeographyQuestion] {
        all.filter { $0.nodeId == nodeId }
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

}

enum SubjectiveQuestionData {
    static var all: [SubjectiveQuestion] { AuthoredSubjectiveQuestionData.all.map { enhanced($0) } }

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
                                  diagnostics: diagnostics,
                                  diagram: question.diagram)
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
