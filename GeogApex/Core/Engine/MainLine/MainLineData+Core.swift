import Foundation

// 内容按模块拆分到 MainLineData+<Module>.swift；本文件只保留装配逻辑、查找函数、
// 深讲词典装配和 node()/kp() 构建器。新增模块时在对应 +Module.swift 里建一个 static let
// ...Nodes 数组，再加进下面的拼接列表即可。深讲内容（deepExplanations）按批次拆分到
// MainLineData+Deep<Batch>.swift，同样在下面 merging 进最终词典。
//
// 考点 ID 分段约定（避免跨模块冲突）：k01xx-k18xx = 现有18关；k20xx+ = 必修1/2新增；
// k30xx+ = 中国分区地理；k40xx+ = 世界分区地理；具体分段在各 +Module.swift 文件顶部注释里写明。
enum MainLineData {
    static let nodes: [LearningNode] =
        juniorNodes +
        required1Nodes +
        required2Nodes +
        elective2Nodes +
        elective3Nodes +
        elective1Nodes +
        required1SupplementNodes +
        required2SupplementNodes +
        elective1SupplementNodes +
        elective2SupplementNodes +
        elective3SupplementNodes +
        regionalChinaNodes +
        regionalWorldNodes +
        regionalWorldSupplementNodes +
        populationStructureSupplementNodes +
        sprintNodes

    static var allKnowledgePoints: [KnowledgePoint] {
        nodes.flatMap(\.knowledgePoints)
    }

    static func node(id: String) -> LearningNode? {
        nodes.first { $0.id == id }
    }

    static func knowledge(id: String) -> KnowledgePoint? {
        allKnowledgePoints.first { $0.id == id }
    }

    static func coveragePoints(for node: LearningNode) -> [KnowledgePoint] {
        node.knowledgePoints
    }

    static let deepExplanations: [String: KnowledgeExplanation] =
        originalDeepExplanations
        .merging(backfillDeepExplanations) { _, new in new }
        .merging(batch1DeepExplanations) { _, new in new }
        .merging(batch2DeepExplanations) { _, new in new }
        .merging(batch3DeepExplanations) { _, new in new }
        .merging(batch4DeepExplanations) { _, new in new }
        .merging(batch5DeepExplanations) { _, new in new }
        .merging(batch6DeepExplanations) { _, new in new }
        .merging(batch7DeepExplanations) { _, new in new }
        .merging(batch8DeepExplanations) { _, new in new }
        .merging(batch9DeepExplanations) { _, new in new }
        .merging(batch10DeepExplanations) { _, new in new }

    static func node(_ id: String,
                      _ order: Int,
                      _ stage: Stage,
                      _ topic: GeographyTopic,
                      _ title: String,
                      _ tagline: String,
                      _ weapon: GeographyWeapon,
                      _ points: [KnowledgePoint]) -> LearningNode {
        LearningNode(id: id,
                     order: order,
                     stage: stage,
                     topic: topic,
                     title: title,
                     tagline: tagline,
                     knowledgePoints: points,
                     practiceIds: points.map(\.id),
                     bossCaseId: "boss_\(id)",
                     weaponUnlocked: weapon)
    }

    static func kp(_ id: String,
                    _ title: String,
                    _ detail: String,
                    _ grade: ImportanceGrade,
                    _ cardType: MemoryCardType,
                    _ pitfall: String? = nil,
                    _ keywords: [String] = []) -> KnowledgePoint {
        let explanation: KnowledgeExplanation
        if var authored = deepExplanations[id] {
            authored.isHandAuthored = true
            explanation = authored
        } else {
            explanation = KnowledgeExplanation(
                mustRecite: [detail],
                plainExplanation: defaultExplanation(for: title, keywords: keywords),
                answerTemplate: ["定位区域与题型", "列出关键地理要素", "写清因果过程", "回扣材料和设问"],
                triggerScenes: keywords,
                confusions: pitfall.map { [$0] } ?? [],
                commonTraps: pitfall.map { [$0] } ?? [],
                sampleAnswerSentences: ["从\(keywords.first ?? title)角度看，材料所示现象受\(title)影响，应结合区域背景具体分析。"],
                reciteChecklist: keywords.isEmpty ? [title] : keywords
            )
        }

        return KnowledgePoint(id: id,
                       title: title,
                       detail: detail,
                       grade: grade,
                       cardType: cardType,
                       pitfall: pitfall,
                       keywords: keywords,
                       explanation: explanation)
    }

    static func defaultExplanation(for title: String, keywords: [String]) -> String {
        let keywordText = keywords.isEmpty ? "相关地理概念" : keywords.joined(separator: "、")
        return "掌握\(title)的关键是抓住\(keywordText)等核心概念。先识别题目中的触发词，再结合区域背景和材料信息，用地理术语组织成因果链作答。注意不要只背结论，要理解过程和原理。"
    }
}
