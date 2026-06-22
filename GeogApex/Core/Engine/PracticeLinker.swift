import Foundation

enum PracticeLinker {
    static func choiceQuestions(knowledgeIds: [String]) -> [GeographyQuestion] {
        let wanted = Set(knowledgeIds)
        return QuestionBank.all.filter { wanted.contains($0.knowledgeId) }
    }

    static func subjectiveQuestions(knowledgeIds: [String]) -> [SubjectiveQuestion] {
        let wanted = Set(knowledgeIds)
        return SubjectiveQuestionData.all.filter { wanted.contains($0.knowledgeId) }
    }

    static func choiceQuestions(for concept: ConceptNode) -> [GeographyQuestion] {
        choiceQuestions(knowledgeIds: knowledgeIds(for: concept))
    }

    static func subjectiveQuestions(for concept: ConceptNode) -> [SubjectiveQuestion] {
        subjectiveQuestions(knowledgeIds: knowledgeIds(for: concept))
    }

    static func choiceQuestions(for guide: WeaponGuide) -> [GeographyQuestion] {
        let byWeapon = QuestionBank.all.filter { $0.weapon == guide.weapon }
        if !byWeapon.isEmpty {
            return byWeapon
        }
        return fallbackChoiceQuestions(for: guide.weapon)
    }

    static func subjectiveQuestions(for guide: WeaponGuide) -> [SubjectiveQuestion] {
        let nodeIds = Set(MainLineData.nodes.filter { $0.weaponUnlocked == guide.weapon }.map(\.id))
        let byNode = SubjectiveQuestionData.all.filter { nodeIds.contains($0.nodeId) }
        if !byNode.isEmpty {
            return byNode
        }
        return subjectiveQuestions(knowledgeIds: fallbackKnowledgeIds(for: guide.weapon))
    }

    static func choiceQuestions(for duel: BossDuel) -> [GeographyQuestion] {
        let nodeQuestions = QuestionBank.questions(nodeId: duel.nodeId)
        if !nodeQuestions.isEmpty {
            return nodeQuestions
        }
        return choiceQuestions(for: WeaponGuide(weapon: duel.weapon,
                                               tagline: "",
                                               whenToUse: [],
                                               steps: [],
                                               exampleCaseId: nil))
    }

    static func choiceQuestions(for drill: TrapDrill) -> [GeographyQuestion] {
        let direct = QuestionBank.all.filter {
            $0.knowledgeId == drill.knowledgeId &&
            !$0.trapTags.isEmpty
        }
        if !direct.isEmpty {
            return direct
        }
        return QuestionBank.all.filter { $0.knowledgeId == drill.knowledgeId }
    }

    static func subjectiveQuestions(for template: AnswerTemplate) -> [SubjectiveQuestion] {
        let matched = SubjectiveQuestionData.all.filter { question in
            matchesTemplate(template, prompt: question.prompt) ||
            question.answerPoints.contains { matchesTemplate(template, prompt: $0) }
        }
        if !matched.isEmpty {
            return matched
        }
        return subjectiveQuestions(knowledgeIds: fallbackKnowledgeIds(for: template))
    }

    static func choiceQuestions(for template: AnswerTemplate) -> [GeographyQuestion] {
        let subjectiveIds = Set(subjectiveQuestions(for: template).map(\.knowledgeId))
        if !subjectiveIds.isEmpty {
            return choiceQuestions(knowledgeIds: Array(subjectiveIds))
        }
        return choiceQuestions(knowledgeIds: fallbackKnowledgeIds(for: template))
    }

    static func choiceQuestions(for subject: SubjectResponsibility) -> [GeographyQuestion] {
        choiceQuestions(knowledgeIds: subject.knowledgeIds)
    }

    static func subjectiveQuestions(for subject: SubjectResponsibility) -> [SubjectiveQuestion] {
        subjectiveQuestions(knowledgeIds: subject.knowledgeIds)
    }

    static func choiceQuestions(for item: MaterialCase) -> [GeographyQuestion] {
        choiceQuestions(knowledgeIds: item.knowledgeIds)
    }

    static func subjectiveQuestions(for item: MaterialCase) -> [SubjectiveQuestion] {
        subjectiveQuestions(knowledgeIds: item.knowledgeIds)
    }

    private static func fallbackChoiceQuestions(for weapon: GeographyWeapon) -> [GeographyQuestion] {
        choiceQuestions(knowledgeIds: fallbackKnowledgeIds(for: weapon))
    }

    private static func knowledgeIds(for concept: ConceptNode) -> [String] {
        switch concept.id {
        case "c_map": return ["k0101", "k0102", "k0301", "k1601", "k1602"]
        case "c_climate": return ["k0501", "k0502", "k0601", "k0602"]
        case "c_water": return ["k0701", "k0702", "k0801", "k1401"]
        case "c_location": return ["k1002", "k1101", "k1201", "k1202"]
        case "c_region": return ["k0302", "k1301", "k1302", "k1401", "k1501"]
        case "c_answer": return ["k1701", "k1702", "k1801", "k1802"]
        default:
            return MainLineData.allKnowledgePoints
                .filter { point in
                    concept.triggerWords.contains { word in
                        point.title.contains(word) || point.detail.contains(word) || point.keywords.contains(word)
                    }
                }
                .map(\.id)
        }
    }

    private static func fallbackKnowledgeIds(for weapon: GeographyWeapon) -> [String] {
        switch weapon {
        case .coordinateLocator: return ["k0101", "k0301"]
        case .scaleCompass: return ["k0102", "k0101"]
        case .isolineDecoder: return ["k1601", "k1602"]
        case .earthMovementClock: return ["k0401", "k0402"]
        case .climateCauseChain: return ["k0601", "k0602"]
        case .weatherSystemSketch: return ["k0501", "k0502"]
        case .riverFeatureMatrix: return ["k0701", "k0702"]
        case .landformProcessChain: return ["k0801", "k0802"]
        case .regionLocator: return ["k0201", "k0301", "k1301"]
        case .locationFactorMatrix: return ["k1101", "k1201"]
        case .industryChain: return ["k1201", "k1202"]
        case .urbanPopulationModel: return ["k1001", "k1002"]
        case .humanLandCoordination: return ["k0901", "k1302", "k1401", "k1501"]
        case .chartTrapFilter: return TrapDrillData.all.map(\.knowledgeId)
        case .materialSlicer: return ["k0601", "k1301", "k1801"]
        case .answerTemplate: return ["k1801", "k1802", "k1701"]
        case .disasterChainAnalysis: return ["k2001", "k2002", "k2003", "k2004"]
        case .oceanCurrentModel: return ["k2005", "k2006"]
        }
    }

    private static func fallbackKnowledgeIds(for template: AnswerTemplate) -> [String] {
        switch template.id {
        case "tpl_cause": return ["k0601", "k0701", "k0801"]
        case "tpl_measure": return ["k1302", "k1402", "k1501"]
        case "tpl_impact": return ["k1202", "k1401", "k0901"]
        case "tpl_evaluate": return ["k1202", "k1301", "k1302"]
        case "tpl_compare": return ["k1602", "k1001", "k1002"]
        default: return ["k1801", "k1802"]
        }
    }

    private static func matchesTemplate(_ template: AnswerTemplate, prompt: String) -> Bool {
        template.promptType
            .split(separator: "、")
            .map(String.init)
            .contains { prompt.contains($0) }
    }
}
