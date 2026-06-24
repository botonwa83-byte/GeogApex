import SwiftUI

enum PremiumContentPlan {
    static let title = "解锁高分答案系统"
    static let tagline = "买到的不是题量，而是把材料读成采分点、把知识点写成高分句的能力。"

    static var freeSummary: String {
        "免费已开放：初中空间底盘 \(PurchaseManager.freeNodeCount) 关、\(PurchaseManager.freeWeaponCount) 把武器、\(PurchaseManager.freeMaterialCaseCount) 个材料案例、\(PurchaseManager.freeDuelCount) 个 Boss 双解、\(PurchaseManager.freeExamPracticeCount) 套高考比例套练。"
    }

    static var unlockSummary: String {
        "解锁后：高中必修/选必/冲刺主线、高考比例套练、综合题题型池、材料切片、地理要素矩阵、Boss 双解和复习闭环全部开放；每题都接回考点、解析和答案句，一次买断永久使用。"
    }

    static var paywallFootnote: String {
        "一次买断，永久使用；无订阅、无续费，换机后可恢复购买。"
    }

    static var pillars: [PremiumPillar] {
        [
            PremiumPillar(
                icon: "map",
                title: "完整登顶主线",
                detail: "从初中地图底盘到高中必修、选必和冲刺综合题，\(MainLineData.nodes.count) 关按考试模块串起来。",
                metric: "\(MainLineData.nodes.count) 关"
            ),
            PremiumPillar(
                icon: "text.book.closed",
                title: "考点讲到能写",
                detail: "S/A 高频点不只背定义，还配触发词、易混点、答题模板和能直接迁移的高分句。",
                metric: "\(MainLineData.allKnowledgePoints.filter(\.hasDeepExplanation).count) 个深讲"
            ),
            PremiumPillar(
                icon: "pencil.and.list.clipboard",
                title: "高考比例套练",
                detail: "按 48 分选择题 + 52 分非选择题组织训练，解析强调秒判、错因和迁移，不用题量冒充分值权重。",
                metric: "48/52"
            ),
            PremiumPillar(
                icon: "text.append",
                title: "阅卷式采分点",
                detail: "覆盖成因、措施、影响、评价、对比，每道题按材料落点、地理术语、因果链和风险限制给答案。",
                metric: "\(SubjectiveQuestionType.allCases.count) 类"
            ),
            PremiumPillar(
                icon: "scissors",
                title: "材料题答案工厂",
                detail: "用区域、要素、过程、图表、知识点五刀切材料，再输出答案句。",
                metric: "\(MaterialCaseData.all.count) 案例"
            ),
            PremiumPillar(
                icon: "shield.lefthalf.filled",
                title: "秒杀武器库",
                detail: "区位矩阵、气候成因链、河流特征矩阵、图表排雷、综合题模板等方法直接配题练。",
                metric: "\(WeaponGuideData.all.count) 把"
            ),
            PremiumPillar(
                icon: "bolt.shield",
                title: "Boss 双解对决",
                detail: "同一题对比常规解和武器解，展示为什么能更快、更稳、更像答案。",
                metric: "\(BossDuelData.all.count) 场"
            )
        ]
    }

    static var heroBenefits: [PremiumBenefit] {
        [
            PremiumBenefit(icon: "doc.text.magnifyingglass",
                           color: .apexLava,
                           title: "解锁 \(ExamPracticeData.all.count) 套高考比例套练",
                           detail: "按分值权重排题：16 道选择题练秒判和排雷，4 道非选择题练阅卷采分点。"),
            PremiumBenefit(icon: "text.append",
                           color: .apexMystery,
                           title: "解锁高分答案句",
                           detail: "成因、措施、影响、评价、对比不再混成一种“主观题”，每题给材料落点和可迁移表达。"),
            PremiumBenefit(icon: "scissors",
                           color: .apexGold,
                           title: "解锁材料切片与答案工厂",
                           detail: "把材料拆成区域、要素、过程、图表、知识点，再组织成像标准答案的句子。"),
            PremiumBenefit(icon: "tablecells",
                           color: .apexEmerald,
                           title: "解锁地理要素矩阵",
                           detail: "自然条件、区位条件、区域背景、人类活动分清，减少综合题漏角度。"),
            PremiumBenefit(icon: "shield.lefthalf.filled",
                           color: .apexStarBlue,
                           title: "解锁全套 \(WeaponGuideData.all.count) 把秒杀武器",
                           detail: "气候成因链、等值线判读、区位因素矩阵、综合题模板，每把武器都接回真题式练习。"),
            PremiumBenefit(icon: "infinity",
                           color: .apexGold,
                           title: "一次买断，永久使用",
                           detail: "无订阅、无续费，内容持续更新，支持换机恢复购买。")
        ]
    }
}

struct PremiumPillar: Identifiable {
    let icon: String
    let title: String
    let detail: String
    let metric: String

    var id: String { title }
}

struct PremiumBenefit: Identifiable {
    let icon: String
    let color: Color
    let title: String
    let detail: String

    var id: String { title }
}
