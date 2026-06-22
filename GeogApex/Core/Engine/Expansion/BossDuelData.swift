import Foundation

enum BossDuelData {
    static let all: [BossDuel] = [
        duel("boss_n06", "n06", "气候成因压轴", .climateCauseChain, "五因子拆气候，比只背气候类型更稳。",
             ["先判纬度和海陆位置", "再看环流、地形、洋流", "最后贴材料解释气温和降水"]),
        duel("boss_n07", "n07", "水文特征综合题", .riverFeatureMatrix, "补给、流量、汛期、含沙量逐项得分。",
             ["定位气候区判断补给类型", "分析流量大小和季节变化", "写清水文特征与地形气候的联系"]),
        duel("boss_n09", "n09", "自然地理整体性", .humanLandCoordination, "牵一发而动全身，要素联动写完整。",
             ["识别变化的要素", "推导连锁反应链条", "写出人地关系和生态影响"]),
        duel("boss_n11", "n11", "农业区位评价", .locationFactorMatrix, "自然条件加社会经济，优势限制分开写。",
             ["先写自然条件：气候地形水源土壤", "再写社会经济：市场交通劳动力技术", "最后补限制因素和可持续方向"]),
        duel("boss_n12", "n12", "产业转移评价", .industryChain, "转出地承接地双向分析，利弊都要写。",
             ["先分析转出地的推力和拉力", "再分析承接地的承接条件", "最后写产业转移对两地的影响"]),
        duel("boss_n14", "n14", "流域治理综合题", .humanLandCoordination, "上中下游分段，开发保护并写。",
             ["定位流域分段", "找水文、泥沙、灾害信息", "对应治理措施和影响"]),
        duel("boss_n15", "n15", "资源安全措施题", .humanLandCoordination, "供需两端发力，多元替代并重。",
             ["供给端：开源增储多元进口", "需求端：提效节约产业升级", "保障端：储备体系和风险应对"]),
        duel("boss_n16", "n16", "图表判读易错题", .chartTrapFilter, "单位、图例、异常点先排雷。",
             ["先看标题图例单位", "读趋势和结构", "判断选项是否超出图示"])
    ]

    static func duel(id: String) -> BossDuel? {
        all.first { $0.id == id }
    }

    private static func duel(_ id: String,
                             _ nodeId: String,
                             _ title: String,
                             _ weapon: GeographyWeapon,
                             _ insight: String,
                             _ weaponSteps: [String]) -> BossDuel {
        BossDuel(id: id,
                 nodeId: nodeId,
                 title: title,
                 material: "高考地理综合材料包含位置图、统计图和区域发展背景。",
                 question: "结合材料完成地理分析。",
                 standard: SolutionPath(title: "常规解：逐段摘材料", steps: ["读材料", "回忆相关知识", "尝试组织答案"], timeMinutes: 7),
                 weaponPath: SolutionPath(title: "武器解：结构化拆题", steps: weaponSteps, timeMinutes: 3),
                 weapon: weapon,
                 keyInsight: insight,
                 sampleAnswer: ["先完成空间定位和题型判断。", "按自然、人文和区域限定组织因果链。", "每个要点回扣材料中的图表或地名。"])
    }
}
