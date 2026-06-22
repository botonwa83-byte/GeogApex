import Foundation

enum ImportanceGrade: String, Codable, CaseIterable, Identifiable, Comparable {
    case s = "S"
    case a = "A"
    case b = "B"
    case c = "C"

    var id: String { rawValue }

    var scoreRange: String {
        switch self {
        case .s: return "90-100"
        case .a: return "75-89"
        case .b: return "55-74"
        case .c: return "0-54"
        }
    }

    var reviewIntervals: [Int] {
        switch self {
        case .s: return [1, 2, 4, 7, 15, 30]
        case .a: return [1, 3, 7, 15, 30, 60]
        case .b: return [2, 7, 15, 30, 60]
        case .c: return [7, 30, 60]
        }
    }

    static func < (lhs: ImportanceGrade, rhs: ImportanceGrade) -> Bool {
        lhs.rank < rhs.rank
    }

    private var rank: Int {
        switch self {
        case .s: return 3
        case .a: return 2
        case .b: return 1
        case .c: return 0
        }
    }
}

enum MemoryCardType: String, Codable, CaseIterable, Identifiable {
    case formula = "公式卡"
    case map = "地图卡"
    case boundary = "边界卡"
    case process = "过程卡"
    case template = "模板卡"

    var id: String { rawValue }
}

enum RecallMode: String, Codable, CaseIterable, Identifiable {
    case recognize = "认得出"
    case recite = "背得出"
    case distinguish = "分得清"
    case apply = "用得上"

    var id: String { rawValue }
}

enum SubjectiveQuestionType: String, Codable, CaseIterable, Identifiable {
    case cause = "成因题"
    case measure = "措施题"
    case impact = "影响题"
    case evaluation = "评价题"
    case comparison = "对比题"

    var id: String { rawValue }

    var shortName: String {
        switch self {
        case .cause: return "成因"
        case .measure: return "措施"
        case .impact: return "影响"
        case .evaluation: return "评价"
        case .comparison: return "对比"
        }
    }
}

enum GeographyTopic: String, Codable, CaseIterable, Identifiable {
    case juniorEarthMap
    case juniorChinaWorld
    case juniorRegionalBasics
    case earthMovement
    case atmosphere
    case hydrologyLandform
    case naturalEnvironment
    case naturalDisaster
    case oceanMovement
    case populationUrban
    case industryTransport
    case regionalDevelopment
    case resourceSecurity
    case mapChart
    case regionalChina
    case regionalWorld
    case sprint

    var id: String { rawValue }

    var name: String {
        switch self {
        case .juniorEarthMap: return "地球与地图"
        case .juniorChinaWorld: return "中国与世界地理"
        case .juniorRegionalBasics: return "区域认知基础"
        case .earthMovement: return "地球运动"
        case .atmosphere: return "大气与气候"
        case .hydrologyLandform: return "水文与地貌"
        case .naturalEnvironment: return "自然环境整体性"
        case .naturalDisaster: return "自然灾害与防治"
        case .oceanMovement: return "海水运动"
        case .populationUrban: return "人口与城市"
        case .industryTransport: return "产业与交通区位"
        case .regionalDevelopment: return "区域发展"
        case .resourceSecurity: return "资源环境安全"
        case .mapChart: return "地图图表判读"
        case .regionalChina: return "中国分区地理"
        case .regionalWorld: return "世界分区地理"
        case .sprint: return "冲刺综合"
        }
    }

    var stage: Stage {
        switch self {
        case .juniorEarthMap, .juniorChinaWorld, .juniorRegionalBasics: return .junior
        case .earthMovement, .atmosphere, .hydrologyLandform, .naturalEnvironment, .naturalDisaster, .oceanMovement, .populationUrban, .industryTransport: return .required
        case .regionalDevelopment, .resourceSecurity, .mapChart, .regionalChina, .regionalWorld: return .elective
        case .sprint: return .sprint
        }
    }

    var icon: String {
        switch self {
        case .juniorEarthMap: return "map"
        case .juniorChinaWorld: return "globe.asia.australia"
        case .juniorRegionalBasics: return "square.grid.3x3"
        case .earthMovement: return "sun.max"
        case .atmosphere: return "cloud.sun"
        case .hydrologyLandform: return "water.waves"
        case .naturalEnvironment: return "leaf"
        case .naturalDisaster: return "exclamationmark.triangle"
        case .oceanMovement: return "arrow.triangle.2.circlepath"
        case .populationUrban: return "building.2"
        case .industryTransport: return "shippingbox.and.arrow.backward"
        case .regionalDevelopment: return "point.3.connected.trianglepath.dotted"
        case .regionalChina: return "flag"
        case .regionalWorld: return "globe"
        case .resourceSecurity: return "shield.lefthalf.filled"
        case .mapChart: return "chart.xyaxis.line"
        case .sprint: return "target"
        }
    }
}

enum GeographyWeapon: String, Codable, CaseIterable, Identifiable {
    case coordinateLocator
    case scaleCompass
    case isolineDecoder
    case earthMovementClock
    case climateCauseChain
    case weatherSystemSketch
    case riverFeatureMatrix
    case landformProcessChain
    case regionLocator
    case locationFactorMatrix
    case industryChain
    case urbanPopulationModel
    case humanLandCoordination
    case chartTrapFilter
    case materialSlicer
    case answerTemplate
    case disasterChainAnalysis
    case oceanCurrentModel

    var id: String { rawValue }

    var name: String {
        switch self {
        case .coordinateLocator: return "经纬定位"
        case .scaleCompass: return "比例尺方向"
        case .isolineDecoder: return "等值线判读"
        case .earthMovementClock: return "地球运动时钟"
        case .climateCauseChain: return "气候成因链"
        case .weatherSystemSketch: return "天气系统草图"
        case .riverFeatureMatrix: return "河流特征矩阵"
        case .landformProcessChain: return "地貌过程链"
        case .regionLocator: return "区域定位四步"
        case .locationFactorMatrix: return "区位因素矩阵"
        case .industryChain: return "产业链推演"
        case .urbanPopulationModel: return "人口城市模型"
        case .humanLandCoordination: return "人地协调框架"
        case .chartTrapFilter: return "图表排雷"
        case .materialSlicer: return "材料切片"
        case .answerTemplate: return "综合题模板"
        case .disasterChainAnalysis: return "灾害链分析"
        case .oceanCurrentModel: return "洋流分布模型"
        }
    }

    var icon: String {
        switch self {
        case .coordinateLocator: return "location.north.line"
        case .scaleCompass: return "safari"
        case .isolineDecoder: return "waveform.path.ecg"
        case .earthMovementClock: return "clock.arrow.circlepath"
        case .climateCauseChain: return "cloud.bolt.rain"
        case .weatherSystemSketch: return "wind"
        case .riverFeatureMatrix: return "water.waves"
        case .landformProcessChain: return "mountain.2"
        case .regionLocator: return "mappin.and.ellipse"
        case .locationFactorMatrix: return "tablecells"
        case .industryChain: return "arrow.triangle.branch"
        case .urbanPopulationModel: return "building.2.crop.circle"
        case .humanLandCoordination: return "leaf.circle"
        case .disasterChainAnalysis: return "exclamationmark.triangle"
        case .oceanCurrentModel: return "arrow.triangle.2.circlepath"
        case .chartTrapFilter: return "exclamationmark.triangle"
        case .materialSlicer: return "scissors"
        case .answerTemplate: return "text.append"
        }
    }
}

struct KnowledgePoint: Codable, Identifiable {
    let id: String
    let title: String
    let detail: String
    let grade: ImportanceGrade
    let cardType: MemoryCardType
    var pitfall: String? = nil
    var keywords: [String] = []
    var explanation: KnowledgeExplanation = KnowledgeExplanation()

    var hasDeepExplanation: Bool { explanation.isHandAuthored }
    var mustReciteLines: [String] { explanation.mustRecite.isEmpty ? [detail] : explanation.mustRecite }
    var sampleAnswerSentences: [String] {
        explanation.sampleAnswerSentences.isEmpty ? [detail] : explanation.sampleAnswerSentences
    }
    var commonTrapLines: [String] {
        var lines = explanation.commonTraps
        if let pitfall, !pitfall.isEmpty {
            lines.insert(pitfall, at: 0)
        }
        return lines
    }
}

struct KnowledgeExplanation: Codable, Equatable {
    var mustRecite: [String] = []
    var plainExplanation: String = ""
    var answerTemplate: [String] = []
    var triggerScenes: [String] = []
    var confusions: [String] = []
    var commonTraps: [String] = []
    var sampleAnswerSentences: [String] = []
    var reciteChecklist: [String] = []
    /// True only for explanations hand-authored in `MainLineData.deepExplanations`;
    /// false for the generic template-filled fallback so paywall/UI "深讲" claims stay honest.
    var isHandAuthored: Bool = false
}

struct LearningNode: Codable, Identifiable {
    let id: String
    var order: Int
    let stage: Stage
    let topic: GeographyTopic
    let title: String
    let tagline: String
    let knowledgePoints: [KnowledgePoint]
    let practiceIds: [String]
    var bossCaseId: String? = nil
    var weaponUnlocked: GeographyWeapon? = nil

    var allPracticeIds: [String] {
        MainLineData.coveragePoints(for: self).flatMap { point in
            (0..<QuestionBank.questionCount(for: point.grade)).map { variant in
                "q_\(id)_\(point.id)_\(variant)"
            }
        }
    }
}

enum NodeState {
    case locked
    case current
    case completed
}

struct GeographyQuestion: Codable, Identifiable {
    let id: String
    let nodeId: String
    let knowledgeId: String
    let topic: GeographyTopic
    let stage: Stage
    let prompt: String
    let options: [String]
    let answerIndex: Int
    let explanation: String
    var trapTags: [String] = []
    var weapon: GeographyWeapon? = nil
    var diagram: GeoDiagram? = nil
}

struct SubjectiveQuestion: Identifiable {
    let id: String
    let nodeId: String
    let knowledgeId: String
    let grade: ImportanceGrade
    let questionType: SubjectiveQuestionType
    let score: Int
    let material: String
    let prompt: String
    let answerPoints: [String]
    let diagnostics: [String]
    let diagram: GeoDiagram?

    init(id: String,
         nodeId: String,
         knowledgeId: String,
         grade: ImportanceGrade,
         questionType: SubjectiveQuestionType = .cause,
         score: Int = 13,
         material: String,
         prompt: String,
         answerPoints: [String],
         diagnostics: [String],
         diagram: GeoDiagram? = nil) {
        self.id = id
        self.nodeId = nodeId
        self.knowledgeId = knowledgeId
        self.grade = grade
        self.questionType = questionType
        self.score = score
        self.material = material
        self.prompt = prompt
        self.answerPoints = answerPoints
        self.diagnostics = diagnostics
        self.diagram = diagram
    }
}

struct SolutionPath: Codable {
    let title: String
    let steps: [String]
    let timeMinutes: Double
}

struct BossDuel: Codable, Identifiable {
    let id: String
    let nodeId: String
    let title: String
    let material: String
    let question: String
    let standard: SolutionPath
    let weaponPath: SolutionPath
    let weapon: GeographyWeapon
    let keyInsight: String
    let sampleAnswer: [String]

    var timeRatio: Double { max(standard.timeMinutes / max(weaponPath.timeMinutes, 0.1), 1) }
}

enum TrapCategory: String, Codable, CaseIterable, Identifiable {
    case locationError = "定位错误"
    case chartMisread = "图表误读"
    case factorMissing = "要素漏看"
    case causalityReversed = "因果倒置"
    case absoluteTerm = "绝对化"
    case templateStacking = "模板堆砌"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .locationError: return "mappin.slash"
        case .chartMisread: return "chart.bar.xaxis"
        case .factorMissing: return "square.stack.3d.down.right"
        case .causalityReversed: return "arrow.uturn.left"
        case .absoluteTerm: return "exclamationmark.octagon"
        case .templateStacking: return "doc.on.doc"
        }
    }
}

struct TrapDrill: Identifiable {
    let id: String
    let category: TrapCategory
    let knowledgeId: String
    let stem: String
    let trapOption: String
    let verdict: String
    let correction: String
    let explanation: String
}

struct SubjectResponsibility: Identifiable {
    let id: String
    let title: String
    let role: String
    let canDo: [String]
    let cannotDo: [String]
    let triggerWords: [String]
    let knowledgeIds: [String]
}

struct AnswerTemplate: Identifiable {
    let id: String
    let title: String
    let promptType: String
    let structure: [String]
    let sentenceStarters: [String]
    let diagnostics: [String]
    let sample: String
}

struct ReviewCardState: Codable, Equatable {
    var level: Int = 0
    var nextDue: Date = .distantPast
    var correctCount: Int = 0
    var wrongCount: Int = 0
    var lastReviewed: Date? = nil
}

struct WeaponGuide: Identifiable {
    let weapon: GeographyWeapon
    let tagline: String
    let whenToUse: [String]
    let steps: [String]
    let exampleCaseId: String?

    var id: String { weapon.rawValue }
}

struct MemoryCard: Identifiable {
    let id: String
    let knowledgeId: String
    let type: MemoryCardType
    let grade: ImportanceGrade
    let front: String
    let back: String
    let mode: RecallMode
}

struct MaterialCase: Codable, Identifiable {
    let id: String
    let title: String
    let material: String
    let question: String
    let subject: String
    let action: String
    let object: String
    let goal: String
    let knowledgeIds: [String]
    let answerSentences: [String]
    let diagnostics: [String]
    var diagram: GeoDiagram? = nil
}

struct ConceptNode: Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let grade: ImportanceGrade
    let topic: GeographyTopic
    let triggerWords: [String]
}

struct ConceptEdge: Identifiable {
    let id: String
    let from: String
    let to: String
    let relation: String
}
