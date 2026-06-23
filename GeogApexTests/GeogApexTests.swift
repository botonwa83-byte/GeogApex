import XCTest
@testable import GeogApex

final class GeogApexTests: XCTestCase {
    func testMainLineHasGeographyCoverage() {
        XCTAssertEqual(MainLineData.nodes.count, 50)
        XCTAssertEqual(Set(MainLineData.nodes.map(\.order)), Set(1...50))
        XCTAssertEqual(Set(MainLineData.nodes.map(\.id)).count, MainLineData.nodes.count)
        XCTAssertTrue(MainLineData.nodes.prefix(3).allSatisfy { $0.stage == .junior })
        XCTAssertTrue(MainLineData.nodes.contains { $0.topic == .atmosphere })
        XCTAssertTrue(MainLineData.nodes.contains { $0.topic == .hydrologyLandform })
        XCTAssertTrue(MainLineData.nodes.contains { $0.topic == .industryTransport })
        XCTAssertTrue(MainLineData.nodes.contains { $0.topic == .regionalDevelopment })
        XCTAssertTrue(MainLineData.nodes.contains { $0.topic == .naturalDisaster })
        XCTAssertTrue(MainLineData.nodes.contains { $0.topic == .oceanMovement })
        XCTAssertTrue(MainLineData.nodes.contains { $0.topic == .regionalChina })
        XCTAssertTrue(MainLineData.nodes.contains { $0.topic == .regionalWorld })
        XCTAssertEqual(MainLineData.nodes.last?.stage, .sprint)
    }

    func testKnowledgeQuestionsAndCardsResolve() {
        let ids = MainLineData.allKnowledgePoints.map(\.id)
        XCTAssertEqual(Set(ids).count, ids.count)
        XCTAssertGreaterThanOrEqual(MainLineData.allKnowledgePoints.filter { $0.grade == .s }.count, 20)

        for point in MainLineData.allKnowledgePoints {
            XCTAssertNotNil(MainLineData.knowledge(id: point.id))
            let mcqCount = QuestionBank.all.filter { $0.knowledgeId == point.id }.count
            let minMCQ = (point.grade == .s) ? 3 : 2
            XCTAssertGreaterThanOrEqual(mcqCount, minMCQ, "考点 \(point.id)（\(point.grade.rawValue)级）选择题数量不足，至少需要\(minMCQ)道")
            XCTAssertFalse(SubjectiveQuestionData.questions(knowledgeId: point.id).isEmpty, "考点 \(point.id) 缺综合题")
            XCTAssertFalse(MemoryData.all.filter { $0.knowledgeId == point.id }.isEmpty, "考点 \(point.id) 缺记忆卡")
            XCTAssertTrue(point.hasDeepExplanation, "考点 \(point.id) 缺真实深讲，仍依赖通用兜底解释")
        }
    }

    func testExamPracticeSetsFollowGeographyRatio() {
        XCTAssertEqual(ExamPracticeBlueprint.choiceQuestionCount, 16)
        XCTAssertEqual(ExamPracticeBlueprint.choiceScore, 48)
        XCTAssertEqual(ExamPracticeBlueprint.subjectiveQuestionCount, 4)
        XCTAssertEqual(ExamPracticeBlueprint.subjectiveScore, 52)

        for set in ExamPracticeData.all {
            XCTAssertEqual(set.choiceQuestions.count, 16)
            XCTAssertEqual(set.subjectiveQuestions.count, 4)
            XCTAssertEqual(set.subjectiveQuestions.map(\.score).reduce(0, +), 52)
            XCTAssertTrue(set.choiceQuestions.contains { $0.id.hasPrefix("aq_") })
            XCTAssertTrue(set.subjectiveQuestions.contains { $0.id.hasPrefix("asq_") })

            let topics = Set(set.subjectiveQuestions.compactMap { MainLineData.node(id: $0.nodeId)?.topic })
            XCTAssertTrue(topics.contains(.atmosphere))
            XCTAssertTrue(topics.contains(.resourceSecurity))
            XCTAssertTrue(topics.contains(.industryTransport))
            XCTAssertTrue(topics.contains(.regionalDevelopment))
        }
    }

    func testAuthoredQuestionsAvoidRepeatedPrompts() {
        for point in MainLineData.allKnowledgePoints {
            let prompts = QuestionBank.all
                .filter { $0.knowledgeId == point.id }
                .map(\.prompt)
            XCTAssertEqual(Set(prompts).count, prompts.count, "考点 \(point.id) 存在重复选择题题干")
        }

        for set in ExamPracticeData.all {
            let choicePrompts = set.choiceQuestions.map(\.prompt)
            XCTAssertEqual(Set(choicePrompts).count, choicePrompts.count, "\(set.id) 存在重复选择题题干")

            let subjectivePrompts = set.subjectiveQuestions.map(\.prompt)
            XCTAssertEqual(Set(subjectivePrompts).count, subjectivePrompts.count, "\(set.id) 存在重复主观题题干")
        }
    }

    func testAuthoredPracticeReferencesResolve() {
        XCTAssertGreaterThanOrEqual(AuthoredQuestionData.all.count, ExamPracticeBlueprint.choiceQuestionCount)
        XCTAssertGreaterThanOrEqual(AuthoredSubjectiveQuestionData.all.count, 5)

        for question in AuthoredQuestionData.all {
            XCTAssertNotNil(MainLineData.node(id: question.nodeId), question.id)
            XCTAssertNotNil(MainLineData.knowledge(id: question.knowledgeId), question.id)
            XCTAssertEqual(question.options.count, 4)
            XCTAssertTrue(question.options.indices.contains(question.answerIndex))
            XCTAssertFalse(question.explanation.isEmpty)
        }

        for question in AuthoredSubjectiveQuestionData.all {
            XCTAssertNotNil(MainLineData.node(id: question.nodeId), question.id)
            XCTAssertNotNil(MainLineData.knowledge(id: question.knowledgeId), question.id)
            XCTAssertGreaterThanOrEqual(question.answerPoints.count, 4)
            XCTAssertFalse(question.diagnostics.isEmpty)
        }
    }

    func testQuestionExplanationsAreClearAndPremium() {
        for question in QuestionBank.all {
            let explanation = QuestionBank.premiumExplanation(for: question)
            XCTAssertGreaterThanOrEqual(explanation.count, 90, question.id)
            XCTAssertTrue(explanation.contains("明确答案"), question.id)
            XCTAssertTrue(explanation.contains("秒判口令"), question.id)
            XCTAssertTrue(explanation.contains("为什么选"), question.id)
            XCTAssertTrue(explanation.contains("为什么错"), question.id)
            XCTAssertTrue(explanation.contains("高分迁移"), question.id)
        }
    }

    func testSubjectiveAnswersLookLikeScoringRubrics() {
        for question in SubjectiveQuestionData.all {
            XCTAssertGreaterThanOrEqual(question.answerPoints.count, 4, question.id)
            XCTAssertTrue(question.answerPoints.contains { $0.contains("采分点") || $0.contains("高分句") || $0.contains("材料") }, question.id)
            XCTAssertTrue(question.diagnostics.contains { $0.contains("材料") || $0.contains("图例") || $0.contains("单位") }, question.id)
        }
    }

    func testEveryExerciseHasExplicitAnswerAndReason() {
        for question in QuestionBank.all {
            XCTAssertEqual(question.options.count, 4, question.id)
            XCTAssertTrue(question.options.indices.contains(question.answerIndex), question.id)
            let answer = question.options[question.answerIndex]
            let explanation = QuestionBank.premiumExplanation(for: question)
            XCTAssertTrue(explanation.contains(answer), question.id)
            XCTAssertTrue(explanation.contains("为什么选"), question.id)
            XCTAssertTrue(explanation.contains("为什么错"), question.id)
        }

        for question in SubjectiveQuestionData.all {
            XCTAssertFalse(question.answerPoints.isEmpty, question.id)
            XCTAssertTrue(question.answerPoints.contains { $0.contains("采分点") || $0.contains("高分句") }, question.id)
            XCTAssertTrue(question.diagnostics.contains { $0.contains("材料") || $0.contains("图例") || $0.contains("单位") }, question.id)
        }

        for drill in TrapDrillData.all {
            XCTAssertFalse(drill.correction.isEmpty, drill.id)
            XCTAssertFalse(drill.explanation.isEmpty, drill.id)
            XCTAssertNotEqual(drill.trapOption, drill.correction, drill.id)
        }

        for item in MaterialCaseData.all {
            XCTAssertGreaterThanOrEqual(item.answerSentences.count, 3, item.id)
            XCTAssertFalse(item.diagnostics.isEmpty, item.id)
            XCTAssertTrue(item.answerSentences.joined().count > 30, item.id)
        }

        for duel in BossDuelData.all {
            XCTAssertFalse(duel.sampleAnswer.isEmpty, duel.id)
            XCTAssertFalse(duel.keyInsight.isEmpty, duel.id)
            XCTAssertGreaterThan(duel.timeRatio, 1, duel.id)
        }
    }

    func testPremiumPlanCommunicatesQualityNotOnlyQuantity() {
        let valueText = ([PremiumContentPlan.title,
                          PremiumContentPlan.tagline,
                          PremiumContentPlan.unlockSummary] +
                         PremiumContentPlan.pillars.map(\.detail) +
                         PremiumContentPlan.heroBenefits.map(\.detail))
            .joined(separator: " ")
        XCTAssertTrue(valueText.contains("高分"))
        XCTAssertTrue(valueText.contains("采分"))
        XCTAssertTrue(valueText.contains("材料"))
        XCTAssertTrue(valueText.contains("解析"))
        XCTAssertTrue(valueText.contains("一次买断"))
    }

    func testExpansionDataReferencesResolve() {
        let knowledgeIds = Set(MainLineData.allKnowledgePoints.map(\.id))

        for drill in TrapDrillData.all {
            XCTAssertTrue(knowledgeIds.contains(drill.knowledgeId), drill.id)
            XCTAssertFalse(PracticeLinker.choiceQuestions(for: drill).isEmpty, drill.id)
        }

        for item in SubjectMatrixData.all {
            XCTAssertFalse(item.canDo.isEmpty)
            XCTAssertFalse(item.cannotDo.isEmpty)
            XCTAssertFalse(PracticeLinker.choiceQuestions(for: item).isEmpty, item.id)
            XCTAssertFalse(PracticeLinker.subjectiveQuestions(for: item).isEmpty, item.id)
        }

        for item in MaterialCaseData.all {
            XCTAssertGreaterThanOrEqual(item.answerSentences.count, 3)
            XCTAssertFalse(PracticeLinker.subjectiveQuestions(for: item).isEmpty, item.id)
            for id in item.knowledgeIds {
                XCTAssertTrue(knowledgeIds.contains(id), "\(item.id) -> \(id)")
            }
        }

        for duel in BossDuelData.all {
            XCTAssertNotNil(MainLineData.node(id: duel.nodeId), duel.id)
            XCTAssertGreaterThan(duel.timeRatio, 1)
            XCTAssertFalse(PracticeLinker.choiceQuestions(for: duel).isEmpty, duel.id)
        }

        let duelMaterials = BossDuelData.all.map(\.material)
        XCTAssertEqual(Set(duelMaterials).count, duelMaterials.count, "BossDuel 存在共享的占位材料文本")
        let duelQuestions = BossDuelData.all.map(\.question)
        XCTAssertEqual(Set(duelQuestions).count, duelQuestions.count, "BossDuel 存在共享的占位设问文本")

        let caseMaterials = MaterialCaseData.all.map(\.material)
        XCTAssertEqual(Set(caseMaterials).count, caseMaterials.count, "MaterialCase 存在重复材料文本")
    }

    func testConceptGraphAndWeaponsAreGeographySpecific() {
        XCTAssertFalse(ConceptGraphData.nodes.isEmpty)
        XCTAssertTrue(ConceptGraphData.nodes.contains { $0.title.contains("气候") })
        XCTAssertTrue(GeographyWeapon.allCases.contains(.climateCauseChain))
        XCTAssertTrue(GeographyWeapon.allCases.contains(.isolineDecoder))
        XCTAssertTrue(WeaponGuideData.all.allSatisfy { !$0.steps.isEmpty })

        let conceptIds = Set(ConceptGraphData.nodes.map(\.id))
        for edge in ConceptGraphData.edges {
            XCTAssertTrue(conceptIds.contains(edge.from))
            XCTAssertTrue(conceptIds.contains(edge.to))
        }
    }

    func testGeographyToolsHavePracticeAndConcreteAnswers() {
        for point in HardPointLabData.hardPoints {
            XCTAssertFalse(PracticeLinker.choiceQuestions(knowledgeIds: point.knowledgeIds).isEmpty, point.id)
            XCTAssertFalse(PracticeLinker.subjectiveQuestions(knowledgeIds: point.knowledgeIds).isEmpty, point.id)
            XCTAssertTrue(point.answerFrame.contains { $0.contains("……") || $0.contains("材料") || $0.contains("区域") }, point.id)
        }

        for concept in ConceptGraphData.nodes {
            XCTAssertFalse(PracticeLinker.choiceQuestions(for: concept).isEmpty, concept.id)
            XCTAssertFalse(PracticeLinker.subjectiveQuestions(for: concept).isEmpty, concept.id)
        }

        for subject in SubjectMatrixData.all {
            XCTAssertFalse(PracticeLinker.choiceQuestions(for: subject).isEmpty, subject.id)
            XCTAssertFalse(PracticeLinker.subjectiveQuestions(for: subject).isEmpty, subject.id)
            XCTAssertFalse(subject.triggerWords.isEmpty, subject.id)
        }

        for template in AnswerTemplateData.all {
            XCTAssertFalse(PracticeLinker.choiceQuestions(for: template).isEmpty, template.id)
            XCTAssertFalse(PracticeLinker.subjectiveQuestions(for: template).isEmpty, template.id)
            XCTAssertTrue(template.sample.contains("材料") || template.sample.contains("该地") || template.sample.contains("针对"), template.id)
        }
    }
}
