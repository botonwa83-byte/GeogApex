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

enum SubjectMatrixData {
    static let all: [SubjectResponsibility] = [
        SubjectResponsibility(id: "factor_nature", title: "自然条件", role: "地理现象的基础约束", canDo: ["解释气候、水文、地貌和农业基础", "提供资源、生态和灾害背景", "限定区域发展上限"], cannotDo: ["不能替代市场、交通和政策分析", "不能忽视时间变化"], triggerWords: ["地形", "气候", "水源", "土壤"], knowledgeIds: ["k0601", "k0701", "k0901", "k1101"]),
        SubjectResponsibility(id: "factor_location", title: "区位条件", role: "产业和城市布局的核心框架", canDo: ["分析市场、交通、劳动力和技术", "解释农业、工业、服务业布局", "判断产业转移方向"], cannotDo: ["不能只写自然因素", "不能脱离区域尺度"], triggerWords: ["市场", "交通", "劳动力", "技术"], knowledgeIds: ["k1002", "k1101", "k1201", "k1202"]),
        SubjectResponsibility(id: "factor_region", title: "区域背景", role: "限定答案适用范围", canDo: ["定位经纬度、海陆和区域特征", "判断优势、限制和发展路径", "连接国家战略与地方条件"], cannotDo: ["不能照搬其他区域模式", "不能忽视生态承载力"], triggerWords: ["区域", "流域", "城市群", "因地制宜"], knowledgeIds: ["k0301", "k1301", "k1302", "k1401"]),
        SubjectResponsibility(id: "factor_human", title: "人类活动", role: "改变地理过程并产生人地关系", canDo: ["分析开发、利用、治理和保护", "评价经济、社会、生态影响", "提出可执行措施"], cannotDo: ["不能只写经济收益", "不能突破资源环境承载力"], triggerWords: ["开发", "治理", "产业", "生态"], knowledgeIds: ["k0901", "k1402", "k1501", "k1802"])
    ]
}

enum AnswerTemplateData {
    static let all: [AnswerTemplate] = [
        AnswerTemplate(id: "tpl_cause", title: "成因类", promptType: "原因、成因、为什么", structure: ["定位区域", "自然因素", "人文因素", "主导因素"], sentenceStarters: ["该地位于……", "受……影响", "同时……"], diagnostics: ["是否写区域位置", "是否分层", "是否有因果链"], sample: "该地位于大陆西岸副热带地区，受副热带高压和寒流影响，盛行下沉气流，水汽不易凝结，降水少。"),
        AnswerTemplate(id: "tpl_measure", title: "措施类", promptType: "措施、建议、如何", structure: ["针对问题", "工程/技术措施", "产业/管理措施", "生态约束"], sentenceStarters: ["针对……应……", "通过……提高……", "同时加强……"], diagnostics: ["措施是否对应问题", "是否可执行", "是否兼顾生态"], sample: "针对水资源短缺，应推广节水灌溉，调整作物结构，发展农产品加工，并控制绿洲开发强度。"),
        AnswerTemplate(id: "tpl_impact", title: "影响类", promptType: "影响、意义、作用", structure: ["有利影响", "不利影响", "短期长期", "区域差异"], sentenceStarters: ["有利于……", "可能导致……", "从长远看……"], diagnostics: ["是否双向评价", "是否区分对象", "是否写生态影响"], sample: "材料显示东部研发、中西部制造分工，产业转移有利于承接地增加就业和完善产业链，但也可能带来环境压力，需要提高准入门槛。"),
        AnswerTemplate(id: "tpl_evaluate", title: "评价类", promptType: "评价、利弊、是否合理", structure: ["亮明判断", "优势条件", "限制风险", "优化方向"], sentenceStarters: ["该做法具有合理性，因为……", "但需注意……", "应进一步……"], diagnostics: ["是否有判断", "是否利弊兼顾", "是否提出优化"], sample: "该地材料显示光照强但水资源紧张，发展特色农业具有合理性，但受水资源约束，应走节水、高附加值和生态保护并重路径。"),
        AnswerTemplate(id: "tpl_compare", title: "对比类", promptType: "比较、差异、相同点", structure: ["同指标", "逐项比较", "解释原因", "归纳结论"], sentenceStarters: ["与甲相比，乙……", "二者共同表现为……", "差异主要受……影响"], diagnostics: ["是否同口径比较", "是否写原因", "是否读单位"], sample: "材料中甲市服务业占比上升、人口增长放缓，乙市人口外流且第二产业下降，说明两市产业吸引力和发展阶段不同。")
    ]
}

enum MaterialCaseData {
    static let all: [MaterialCase] = [
        MaterialCase(id: "case_climate", title: "大陆西岸干旱气候", material: "材料给出30°附近大陆西岸、寒流、降水稀少等信息。", question: "分析气候干旱原因。", subject: "自然条件", action: "副高控制、寒流降温减湿", object: "气温与降水", goal: "形成干旱气候", knowledgeIds: ["k0601", "k0602"], answerSentences: ["受副热带高压控制，盛行下沉气流。", "沿岸寒流降温减湿，空气稳定。", "水汽输送和抬升条件不足，降水稀少。"], diagnostics: ["漏写洋流会丢分", "不要只写纬度"]),
        MaterialCase(id: "case_oasis", title: "西北绿洲农业", material: "光照强、昼夜温差大，但水资源紧张。", question: "提出可持续发展措施。", subject: "区域农业", action: "节水、调结构、延链条", object: "绿洲农业", goal: "提高效益并保护生态", knowledgeIds: ["k1101", "k1302"], answerSentences: ["推广节水灌溉，控制高耗水作物。", "利用光照和温差发展特色优质农产品。", "发展加工冷链和品牌营销，提高附加值。"], diagnostics: ["措施要针对缺水", "不能只写扩大规模"]),
        MaterialCase(id: "case_river", title: "流域水土保持", material: "上游植被减少，中下游洪涝和淤积加重。", question: "说明流域治理思路。", subject: "流域系统", action: "退耕还林、水库调度、河道治理", object: "上中下游", goal: "防洪减灾与生态修复", knowledgeIds: ["k0701", "k1401", "k1402"], answerSentences: ["上游增强水源涵养和水土保持。", "中游调蓄洪水、减少泥沙下泄。", "下游疏浚河道，提高行洪能力。"], diagnostics: ["要分上下游", "治理不是单一工程"]),
        MaterialCase(id: "case_industry", title: "产业转移评价", material: "东部保留研发营销，中西部承接制造环节。", question: "评价产业转移影响。", subject: "产业链", action: "空间分工和产业转移", object: "转出地与承接地", goal: "区域协调发展", knowledgeIds: ["k1201", "k1202", "k1301"], answerSentences: ["转出地腾出空间推动产业升级。", "承接地增加就业并带动配套产业。", "承接地需防范污染转移和低端锁定。"], diagnostics: ["必须双向评价", "要写风险"]),
        MaterialCase(id: "case_urban", title: "城市化与功能区", material: "某城市人口快速增长，市中心交通拥堵，工业区向郊区迁移。", question: "分析城市功能区变化及影响。", subject: "城市空间", action: "功能区分化、郊区城市化", object: "城市内部空间结构", goal: "城市合理发展", knowledgeIds: ["k1001", "k1002"], answerSentences: ["商业区集中在市中心，交通便利人流量大。", "工业区向郊区迁移，降低成本减少污染。", "城市化过程中要注意交通拥堵和住房问题。"], diagnostics: ["功能区要对应位置", "要写问题和对策"]),
        MaterialCase(id: "case_energy", title: "能源结构转型", material: "某省煤炭资源丰富，但污染严重，计划发展风电和光伏。", question: "分析能源转型的意义和措施。", subject: "资源安全", action: "能源结构调整、发展新能源", object: "能源供给与环境", goal: "绿色低碳发展", knowledgeIds: ["k1501", "k1502"], answerSentences: ["减少煤炭依赖，降低碳排放，改善空气质量。", "利用当地资源条件发展风电光伏等新能源。", "提高能源利用效率，加强能源储备体系建设。"], diagnostics: ["要写转型的意义", "措施要具体可行"]),
        MaterialCase(id: "case_agriculture", title: "东北商品粮基地", material: "东北平原黑土广布，地广人稀，是我国重要商品粮基地。", question: "评价东北农业发展的区位条件。", subject: "农业区位", action: "商品粮基地建设", object: "东北平原农业", goal: "粮食安全与农业可持续", knowledgeIds: ["k1101", "k1102"], answerSentences: ["优势：耕地面积广，黑土肥沃，夏季雨热同期，机械化水平高。", "限制：纬度高热量不足，作物一年一熟，低温冻害影响大。", "方向：保护黑土和湿地，发展绿色农业和农产品深加工。"], diagnostics: ["优势限制都要写", "不要忽略生态问题"]),
        MaterialCase(id: "case_traffic", title: "交通线建设影响", material: "某山区修建高速公路，带动沿线经济发展，但也造成生态破坏。", question: "评价交通线建设对区域发展的影响。", subject: "产业交通", action: "交通建设与区域发展", object: "沿线地区", goal: "经济发展与生态保护协调", knowledgeIds: ["k1201", "k1301"], answerSentences: ["有利：完善交通网络，加强区域联系，带动相关产业发展。", "不利：破坏植被和野生动物栖息地，可能加剧水土流失。", "对策：做好生态修复，采用桥隧结合方案减少生态影响。"], diagnostics: ["有利不利都要写", "要体现辩证思维"]),
        MaterialCase(id: "case_tourism", title: "旅游开发与保护", material: "某地自然风光独特，少数民族文化浓郁，计划大力发展旅游业。", question: "分析该地发展旅游业的条件及应注意的问题。", subject: "区域发展", action: "旅游开发与文化保护", object: "旅游资源与当地社区", goal: "文旅融合可持续发展", knowledgeIds: ["k1301", "k1302"], answerSentences: ["优势：自然景观独特，民族文化多样，旅游资源丰富。", "问题：可能破坏生态环境，冲击传统文化，基础设施不足。", "措施：合理规划控制游客量，保护文化生态，完善配套设施。"], diagnostics: ["条件和问题都要分析", "要体现因地制宜"]),
        MaterialCase(id: "case_environment", title: "生态环境治理", material: "某地区过去过度开垦导致土地荒漠化严重，近年来实施生态移民和退耕还林。", question: "分析生态治理的措施和意义。", subject: "人地协调", action: "生态修复、退耕还林还草", object: "荒漠化地区", goal: "生态改善与民生改善双赢", knowledgeIds: ["k0901", "k1402", "k1501"], answerSentences: ["生物措施：植树种草，恢复植被，防风固沙。", "工程措施：设置沙障，修建防护林体系。", "管理措施：生态移民，调整产业结构，减轻人口压力。", "意义：改善生态环境，减少沙尘暴，提高当地居民生活质量。"], diagnostics: ["措施要分类写", "要体现人地协调观念"])
    ]
}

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
