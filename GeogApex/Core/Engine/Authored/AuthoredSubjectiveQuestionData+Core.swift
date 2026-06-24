import Foundation

// 手写综合题按批次拆分到 AuthoredSubjectiveQuestionData+<Batch>.swift；本文件只保留装配逻辑、
// 查找函数和 sq() 构建器。新增批次时在对应 +Batch.swift 里建一个 static let
// ...Questions 数组，再加进下面的拼接列表即可。
enum AuthoredSubjectiveQuestionData {
    static let all: [SubjectiveQuestion] =
        backfillQuestions +
        originalQuestions +
        batch1Questions +
        batch2Questions +
        batch3Questions +
        batch4Questions +
        batch5Questions +
        batch6Questions +
        batch7Questions +
        batch8Questions +
        batch9Questions +
        batch10Questions

    static func questions(topic: GeographyTopic) -> [SubjectiveQuestion] {
        all.filter { MainLineData.node(id: $0.nodeId)?.topic == topic }
    }

    static func sq(_ id: String,
                    _ nodeId: String,
                    _ knowledgeId: String,
                    _ grade: ImportanceGrade,
                    _ questionType: SubjectiveQuestionType,
                    _ score: Int,
                    _ material: String,
                    _ prompt: String,
                    _ answerPoints: [String],
                    _ diagnostics: [String],
                    _ diagram: GeoDiagram? = nil) -> SubjectiveQuestion {
        SubjectiveQuestion(id: id,
                           nodeId: nodeId,
                           knowledgeId: knowledgeId,
                           grade: grade,
                           questionType: questionType,
                           score: score,
                           material: material,
                           prompt: prompt,
                           answerPoints: answerPoints,
                           diagnostics: diagnostics,
                           diagram: diagram)
    }
}
