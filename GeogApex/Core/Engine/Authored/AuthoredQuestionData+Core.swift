import Foundation

// 手写选择题按模块拆分到 AuthoredQuestionData+<Module>.swift；本文件只保留装配逻辑、
// 查找函数和 q() 构建器。新增模块时在对应 +Module.swift 里建一个 static let
// ...Questions 数组，再加进下面的拼接列表即可。
enum AuthoredQuestionData {
    static let all: [GeographyQuestion] =
        backfillQuestions +
        juniorQuestions +
        required1Questions +
        required2Questions +
        elective2Questions +
        elective3Questions +
        elective1Questions +
        required1SupplementQuestions +
        required2SupplementQuestions +
        elective1SupplementQuestions +
        elective2SupplementQuestions +
        elective3SupplementQuestions +
        regionalChinaQuestions +
        regionalWorldQuestions +
        regionalWorldSupplementQuestions +
        populationStructureSupplementQuestions +
        sprintQuestions

    static func questions(topic: GeographyTopic) -> [GeographyQuestion] {
        all.filter { $0.topic == topic }
    }

    static func q(_ id: String,
                  _ nodeId: String,
                  _ knowledgeId: String,
                  _ topic: GeographyTopic,
                  _ stage: Stage,
                  _ prompt: String,
                  _ options: [String],
                  _ answerIndex: Int,
                  _ explanation: String,
                  _ trapTags: [String],
                  _ weapon: GeographyWeapon,
                  _ diagram: GeoDiagram? = nil) -> GeographyQuestion {
        GeographyQuestion(id: id,
                          nodeId: nodeId,
                          knowledgeId: knowledgeId,
                          topic: topic,
                          stage: stage,
                          prompt: prompt,
                          options: options,
                          answerIndex: answerIndex,
                          explanation: explanation,
                          trapTags: trapTags,
                          weapon: weapon,
                          diagram: diagram)
    }
}
