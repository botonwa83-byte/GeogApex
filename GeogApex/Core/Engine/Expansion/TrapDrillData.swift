import Foundation

enum TrapDrillData {
    static let all: [TrapDrill] = [
        // 定位错误
        TrapDrill(id: "trap_location_01", category: .locationError, knowledgeId: "k0101", stem: "图示区域位于30°N、90°E附近。", trapOption: "该地位于南半球和西半球。", verdict: "错在半球定位", correction: "30°N在北半球，90°E位于东半球。", explanation: "经纬度先判南北，再按20°W和160°E判东西半球。"),
        TrapDrill(id: "trap_location_02", category: .locationError, knowledgeId: "k0301", stem: "某国位于赤道附近，全年高温多雨。", trapOption: "该国一定位于非洲。", verdict: "错在区域定位", correction: "赤道附近的热带雨林气候分布在非洲、亚洲和南美洲。", explanation: "不能仅凭气候类型直接定位大洲，要结合经纬度和海陆位置综合判断。"),
        TrapDrill(id: "trap_location_03", category: .locationError, knowledgeId: "k0601", stem: "大陆西岸冬雨夏干。", trapOption: "这是地中海气候，一定在北半球。", verdict: "错在南北半球判断", correction: "地中海气候南北半球都有，只是季节相反。", explanation: "南北半球季节相反，不能仅凭雨热不同期就判断在北半球，要看月份。"),
        
        // 图表误读
        TrapDrill(id: "trap_chart_01", category: .chartMisread, knowledgeId: "k1602", stem: "柱状图单位为万吨，折线图单位为%。", trapOption: "两条曲线数值可直接相减比较绝对量。", verdict: "错在单位误读", correction: "不同单位不能直接相减，应分别判断趋势和结构。", explanation: "图表题先看单位、坐标轴和图例。"),
        TrapDrill(id: "trap_chart_02", category: .chartMisread, knowledgeId: "k1601", stem: "等高线图中等高距为100米。", trapOption: "两条等高线之间的地点海拔可以是任意值。", verdict: "错在等值距", correction: "两点海拔必须在两个等高线数值之间，不能超出范围。", explanation: "等值线判读首先要看等值距，数值不能跳出相邻两条线的范围。"),
        TrapDrill(id: "trap_chart_03", category: .chartMisread, knowledgeId: "k1602", stem: "统计图显示某地人口出生率下降。", trapOption: "人口总量一定在减少。", verdict: "错在概念混淆", correction: "出生率下降但只要高于死亡率，人口仍在增长，只是增速放缓。", explanation: "要看清是增长率还是总量，增长率下降不等于总量下降。"),
        
        // 要素漏看
        TrapDrill(id: "trap_factor_01", category: .factorMissing, knowledgeId: "k0601", stem: "分析某地气候成因。", trapOption: "只写纬度高低即可完整解释气温和降水。", verdict: "错在要素漏看", correction: "还要看大气环流、海陆位置、地形和洋流。", explanation: "气候成因通常是多因素共同作用。"),
        TrapDrill(id: "trap_factor_02", category: .factorMissing, knowledgeId: "k1101", stem: "评价农业区位条件。", trapOption: "只写气候和地形等自然条件就行。", verdict: "错在要素不全", correction: "农业区位还要考虑市场、交通、劳动力、技术和政策等社会经济因素。", explanation: "区位分析要自然和人文两方面都写，不能只写一半。"),
        TrapDrill(id: "trap_factor_03", category: .factorMissing, knowledgeId: "k0901", stem: "分析植被破坏的影响。", trapOption: "只写水土流失就行了。", verdict: "错在要素单一", correction: "植被破坏还会影响气候、水文、生物多样性、土壤等多个要素。", explanation: "整体性题目要体现要素联动，不能只写一个方面。"),
        
        // 因果倒置
        TrapDrill(id: "trap_cause_01", category: .causalityReversed, knowledgeId: "k0801", stem: "河流出山口坡度变缓，泥沙堆积。", trapOption: "泥沙堆积导致河流坡度先变缓。", verdict: "错在因果倒置", correction: "坡度变缓、流速下降导致泥沙堆积。", explanation: "地貌题要按动力条件到作用过程再到地貌结果。"),
        TrapDrill(id: "trap_cause_02", category: .causalityReversed, knowledgeId: "k0501", stem: "近地面受热，空气上升形成低压。", trapOption: "因为是低压，所以空气受热上升。", verdict: "错在因果倒置", correction: "先有地面受热，才有空气上升，近地面才形成低压。", explanation: "热力环流的先后顺序是：冷热不均→空气垂直运动→同一水平面气压差→空气水平运动。"),
        TrapDrill(id: "trap_cause_03", category: .causalityReversed, knowledgeId: "k1202", stem: "中西部劳动力成本低，吸引产业转移。", trapOption: "因为产业转移了，所以劳动力成本才低。", verdict: "错在因果倒置", correction: "劳动力成本低是产业转移的原因，不是结果。", explanation: "要分清楚哪个是因、哪个是果，不能把前后发生的事都当成因果。"),
        
        // 绝对化
        TrapDrill(id: "trap_abs_01", category: .absoluteTerm, knowledgeId: "k1302", stem: "区域发展应因地制宜。", trapOption: "所有资源型地区都应发展同一种产业模式。", verdict: "错在绝对化", correction: "区域资源、生态和市场条件不同，发展路径应差异化。", explanation: "看到所有、必然、唯一要警惕。"),
        TrapDrill(id: "trap_abs_02", category: .absoluteTerm, knowledgeId: "k0702", stem: "雨水是重要的河流补给来源。", trapOption: "所有河流的汛期都在夏季。", verdict: "错在绝对化", correction: "地中海气候区的河流汛期在冬季，以冰川融水补给的河流汛期在夏季。", explanation: "看到所有、都、一定这类词要格外小心，地理中很少有绝对的结论。"),
        TrapDrill(id: "trap_abs_03", category: .absoluteTerm, knowledgeId: "k1001", stem: "经济因素影响人口迁移。", trapOption: "人口迁移完全由经济因素决定。", verdict: "错在绝对化", correction: "人口迁移受经济、社会、生态、政策等多种因素共同影响，经济是重要但不是唯一因素。", explanation: "地理题中完全决定、唯一因素这类绝对化表述通常都是错的。"),
        
        // 模板堆砌
        TrapDrill(id: "trap_template_01", category: .templateStacking, knowledgeId: "k1802", stem: "综合题材料给出具体地名和数据。", trapOption: "只要背完自然和人文模板，不需要引用材料。", verdict: "错在模板堆砌", correction: "模板必须贴材料、贴区域、贴设问。", explanation: "高分答案有关键词、因果链和材料落点。"),
        TrapDrill(id: "trap_template_02", category: .templateStacking, knowledgeId: "k1101", stem: "题目要求评价新疆农业的气候条件。", trapOption: "把气候、地形、土壤、水源、市场、交通全部写一遍。", verdict: "错在模板堆砌", correction: "设问限定了气候条件和新疆范围，要围绕限定答题，不能所有要素都写。", explanation: "答题要先审设问限定，不能不管题目问什么都把模板一股脑堆上去。"),
        TrapDrill(id: "trap_template_03", category: .templateStacking, knowledgeId: "k1801", stem: "材料给出具体的数据和图表。", trapOption: "答案里一个材料中的数据和关键词都不用。", verdict: "错在脱离材料", correction: "综合题答案必须引用材料信息，每个得分点都要有材料落点。", explanation: "高考综合题评分标准中，结合材料是重要的得分项，空泛写模板得不了高分。")
    ]

    static func drills(category: TrapCategory) -> [TrapDrill] {
        all.filter { $0.category == category }
    }
}
