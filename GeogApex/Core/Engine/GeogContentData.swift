import Foundation

enum MainLineData {
    static let nodes: [LearningNode] = [
        node("n01", 1, .junior, .juniorEarthMap, "经纬网与地图三要素", "先把位置、方向、距离读准，选择题少丢基础分", .coordinateLocator, [
            kp("k0101", "经纬网定位", "经线指示南北方向，纬线指示东西方向；纬度定南北，经度定东西。", .s, .map, "东西半球不能只看东西经，要用20°W和160°E分界。", ["经纬度", "半球", "方向"]),
            kp("k0102", "比例尺换算", "比例尺等于图上距离除以实地距离，比例尺越大，表示范围越小、内容越详细。", .a, .formula, nil, ["比例尺", "范围", "详略"])
        ]),
        node("n02", 2, .junior, .juniorChinaWorld, "中国地形气候骨架", "中国地理先背骨架，再谈区域差异", .regionLocator, [
            kp("k0201", "三级阶梯", "我国地势西高东低、呈三级阶梯状分布，有利于海洋湿润气流深入内陆并使大河东流。", .s, .process, nil, ["地势", "阶梯", "大河"]),
            kp("k0202", "秦岭淮河线", "秦岭-淮河大致是1月0°C等温线、800毫米年等降水量线、南北方分界线。", .s, .map, "不能把秦岭淮河当作干湿区或温度带的唯一绝对边界。", ["秦岭淮河", "南北差异"])
        ]),
        node("n03", 3, .junior, .juniorRegionalBasics, "世界区域定位", "海陆轮廓、经纬度、气候和产业一起定位", .regionLocator, [
            kp("k0301", "区域定位四步", "看经纬度、海陆位置、典型自然特征和人类活动特征，避免只凭一个地名猜区域。", .a, .template, nil, ["经纬度", "海陆", "区域特征"]),
            kp("k0302", "区域差异", "区域差异来自位置、地形、气候、水文、资源和社会经济条件的组合。", .a, .process, nil, ["差异", "综合分析"])
        ]),
        node("n04", 4, .required, .earthMovement, "地球运动与时间计算", "晨昏线、昼夜长短、地方时是高频硬骨头", .earthMovementClock, [
            kp("k0401", "地方时计算", "经度每相差15°地方时相差1小时，东早西晚。", .s, .formula, "跨日界线要同步判断日期变化。", ["地方时", "东早西晚"]),
            kp("k0402", "昼夜长短", "太阳直射点所在半球昼长夜短，纬度越高昼夜长短差异越大。", .s, .process, nil, ["太阳直射点", "昼夜长短"])
        ]),
        node("n05", 5, .required, .atmosphere, "大气受热与热力环流", "把气压、风向、降水的因果链画出来", .weatherSystemSketch, [
            kp("k0501", "热力环流", "近地面受热空气上升形成低压，冷却下沉形成高压，水平气压梯度力驱动空气由高压流向低压。", .s, .process, nil, ["热力环流", "气压", "风"]),
            kp("k0502", "海陆风与山谷风", "白天陆地或山坡升温快形成低压，风从海洋吹向陆地、从谷地吹向山坡。", .a, .process, "夜晚方向相反，不能套白天结论。", ["海陆风", "山谷风"])
        ]),
        node("n06", 6, .required, .atmosphere, "气候成因与气候图", "纬度、大气环流、海陆、地形、洋流五因子定位", .climateCauseChain, [
            kp("k0601", "气候成因五因子", "气候成因从纬度位置、大气环流、海陆位置、地形和洋流五个角度组织。", .s, .template, nil, ["纬度", "环流", "海陆", "地形", "洋流"]),
            kp("k0602", "气温降水图判读", "先看最冷月温度定温度带，再看降水季节分配定气候类型。", .s, .map, "南半球季节与北半球相反，月份峰值要反读。", ["气候图", "降水季节"])
        ]),
        node("n07", 7, .required, .hydrologyLandform, "河流补给与水文特征", "流量、汛期、含沙量、结冰期按材料落点写", .riverFeatureMatrix, [
            kp("k0701", "河流水文特征", "水文特征包括流量、汛期、含沙量、结冰期、流速、水位季节变化等。", .s, .template, nil, ["水文特征", "流量", "汛期"]),
            kp("k0702", "补给类型", "河流补给可来自雨水、季节性积雪融水、冰川融水、湖泊水和地下水。", .a, .process, nil, ["补给", "融水", "雨水"])
        ]),
        node("n08", 8, .required, .hydrologyLandform, "地貌过程与外力作用", "侵蚀、搬运、堆积对应位置和形态", .landformProcessChain, [
            kp("k0801", "流水地貌", "山区河流以侵蚀下切为主，出山口和下游平原常见堆积地貌。", .s, .process, nil, ["侵蚀", "堆积", "冲积扇"]),
            kp("k0802", "风成地貌", "干旱半干旱区风力侵蚀和堆积显著，风向、沙源、植被影响沙丘形态。", .a, .process, nil, ["风蚀", "风积", "沙丘"])
        ]),
        node("n09", 9, .required, .naturalEnvironment, "自然地理整体性与差异性", "一个要素变，水土气生一起联动", .humanLandCoordination, [
            kp("k0901", "整体性", "自然地理环境各要素相互联系、相互制约、相互渗透，构成统一整体。", .s, .template, nil, ["整体性", "联动"]),
            kp("k0902", "地域分异", "纬度地带性、干湿度地带性和垂直地带性分别受热量、水分、海拔变化主导。", .s, .map, "垂直带谱不是简单复制纬度地带性，还受基带、坡向和海拔影响。", ["地域分异", "垂直带谱"])
        ]),
        node("n10", 10, .required, .populationUrban, "人口迁移与城市空间", "推拉力、成本收益、城市功能区一起判断", .urbanPopulationModel, [
            kp("k1001", "人口迁移推拉力", "人口迁移受就业、收入、教育、医疗、生态、政策和家庭等推拉因素影响。", .a, .template, nil, ["迁移", "推拉力"]),
            kp("k1002", "城市功能区", "商业区多位于交通便利、客流量大的中心或干道交会处，工业区重视地价、交通和环境影响。", .s, .map, nil, ["功能区", "地价", "交通"])
        ]),
        node("n11", 11, .required, .industryTransport, "农业区位与粮食安全", "自然条件定基础，社会经济条件定效率和方向", .locationFactorMatrix, [
            kp("k1101", "农业区位因素", "农业区位从气候、地形、土壤、水源、市场、交通、劳动力、技术和政策分析。", .s, .template, nil, ["农业区位", "自然", "社会经济"]),
            kp("k1102", "粮食安全", "保障粮食安全要守住耕地红线，提高单产和科技水平，完善储运与调控体系。", .a, .template, nil, ["粮食安全", "耕地", "单产"])
        ]),
        node("n12", 12, .required, .industryTransport, "工业交通与产业转移", "成本、市场、技术、交通和政策共同塑造产业空间", .industryChain, [
            kp("k1201", "工业区位因素", "工业区位分析包括原料、能源、市场、交通、劳动力、技术、土地、环境和政策。", .s, .template, nil, ["工业区位", "市场", "交通"]),
            kp("k1202", "产业转移", "产业转移常由成本上升、市场拓展、产业升级、政策引导和区域协作推动。", .s, .process, nil, ["产业转移", "产业升级"])
        ]),
        node("n13", 13, .elective, .regionalDevelopment, "区域发展与因地制宜", "区域题先定优势限制，再选发展路径", .regionLocator, [
            kp("k1301", "区域发展分析", "区域发展要评价资源环境承载力、区位条件、产业基础、生态约束和开放联系。", .s, .template, nil, ["区域发展", "承载力"]),
            kp("k1302", "因地制宜", "发展措施要匹配区域资源禀赋和生态环境，不能照搬其他地区模式。", .s, .boundary, nil, ["因地制宜", "生态约束"])
        ]),
        node("n14", 14, .elective, .regionalDevelopment, "流域开发与生态修复", "上中下游分段分析资源、灾害、产业和生态", .humanLandCoordination, [
            kp("k1401", "流域综合开发", "流域开发要统筹水能、航运、灌溉、防洪、供水、旅游和生态保护。", .s, .template, nil, ["流域", "综合开发"]),
            kp("k1402", "水土流失治理", "水土流失治理需工程措施、生物措施和农业技术措施结合。", .a, .template, nil, ["水土流失", "治理"])
        ]),
        node("n15", 15, .elective, .resourceSecurity, "资源能源与环境安全", "资源题看供需、调配、替代、效率和生态风险", .humanLandCoordination, [
            kp("k1501", "资源安全", "资源安全取决于资源禀赋、供给稳定性、需求强度、利用效率和国际市场风险。", .s, .template, nil, ["资源安全", "供需"]),
            kp("k1502", "双碳与能源结构", "能源转型要提高非化石能源比重，提升能效，并兼顾安全、成本和区域差异。", .a, .process, nil, ["双碳", "能源结构"])
        ]),
        node("n16", 16, .elective, .mapChart, "等值线与统计图判读", "先读图例坐标，再判断趋势、差值和异常点", .isolineDecoder, [
            kp("k1601", "等值线判读", "等值线密集表示变化快，弯曲方向常反映高低值或影响因素。", .s, .map, "不要只凭线条疏密判断高低，必须先看数值。", ["等值线", "疏密", "弯曲"]),
            kp("k1602", "统计图判读", "统计图先看标题、图例、单位和坐标轴，再读变化趋势、峰值、谷值和结构占比。", .s, .map, nil, ["统计图", "趋势", "单位"])
        ]),
        node("n17", 17, .sprint, .sprint, "选择题图表排雷", "定位错误、单位误读、绝对化是高频失分点", .chartTrapFilter, [
            kp("k1701", "选择题排雷", "先判断选项是否符合图示信息，再判断因果关系和区域背景，最后排除绝对化表述。", .s, .template, nil, ["排雷", "图表", "因果"]),
            kp("k1702", "材料限定", "选择题答案必须受材料、图表和设问限定，不能只凭常识延伸。", .a, .boundary, nil, ["限定", "常识陷阱"])
        ]),
        node("n18", 18, .sprint, .sprint, "综合题高分表达", "按自然原因、区位条件、影响评价、治理措施分层得分", .answerTemplate, [
            kp("k1801", "综合题四步", "审设问定题型，切材料找信息，调模板列角度，回材料写结论。", .s, .template, nil, ["审题", "切材料", "模板"]),
            kp("k1802", "答案分层", "高分答案要有关键词、因果链、材料落点和区域限定，避免空泛堆模板。", .s, .template, "只写模板不贴材料，通常只能拿基础分。", ["关键词", "因果链", "材料"])
        ])
    ]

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

    private static let deepExplanations: [String: KnowledgeExplanation] = [
        "k0101": KnowledgeExplanation(
            mustRecite: ["经线指示南北方向，纬线指示东西方向", "纬度定南北，经度定东西", "东西半球以20°W和160°E为界"],
            plainExplanation: "经纬网定位是地理的基础技能。先看纬度（N/S）判断南北半球，再看经度（E/W）结合20°W-160°E判断东西半球。注意：东经不一定在东半球（如170°E在西半球），西经不一定在西半球（如10°W在东半球）。",
            answerTemplate: ["确定经纬度符号", "判断南北半球", "判断东西半球", "结合海陆位置定区域"],
            triggerScenes: ["经纬度", "半球", "方向", "定位"],
            confusions: ["东西半球不能只看东西经", "东经度越大越靠东，西经度越大越靠西"],
            commonTraps: ["把160°E以东当成东半球", "把20°W以西当成东半球"],
            sampleAnswerSentences: ["该地位于北纬X度、东经Y度，属于北半球、东半球，地处亚欧大陆东部。", "根据经纬度判断，该地位于中纬度大陆西岸，常年受西风影响。"],
            reciteChecklist: ["南北半球判断", "东西半球分界线", "经纬线方向", "经纬度读法"]
        ),
        "k0201": KnowledgeExplanation(
            mustRecite: ["我国地势西高东低，呈三级阶梯状分布", "第一二级阶梯分界：昆仑山-祁连山-横断山", "第二三级阶梯分界：大兴安岭-太行山-巫山-雪峰山"],
            plainExplanation: "三级阶梯是中国地形的骨架。第一级阶梯以青藏高原为主，平均海拔4000米以上；第二级阶梯以高原和盆地为主，海拔1000-2000米；第三级阶梯以平原和丘陵为主，海拔500米以下。地势西高东低有利于海洋湿润气流深入内陆，使许多大河东流，沟通东西交通。",
            answerTemplate: ["判断阶梯位置", "描述地形类型", "分析地势对气候的影响", "分析地势对河流的影响"],
            triggerScenes: ["地势", "阶梯", "地形", "河流流向"],
            confusions: ["三级阶梯的分界山脉容易混淆", "第一二级和第二三级分界记混"],
            commonTraps: ["把大兴安岭当成一二阶梯分界", "认为地势只影响河流不影响气候"],
            sampleAnswerSentences: ["我国地势西高东低，呈三级阶梯状分布，有利于海洋湿润气流深入内陆，形成降水。", "阶梯交界处河流落差大，水能资源丰富，适合建设水电站。"],
            reciteChecklist: ["三级阶梯分界山脉", "各级阶梯主要地形", "地势对气候的影响", "地势对河流的影响"]
        ),
        "k0401": KnowledgeExplanation(
            mustRecite: ["经度每相差15°，地方时相差1小时", "经度每相差1°，地方时相差4分钟", "东边的时刻比西边早（东加西减）"],
            plainExplanation: "地方时计算的关键是把握东早西晚、东加西减的原则。先算经度差，再转成时间差（15°/小时，1°/4分钟），然后根据东西方向加减。注意跨日界线时日期要同步变化。",
            answerTemplate: ["确定两地经度差", "将经度差转换为时间差", "判断东西方向", "东加西减计算地方时"],
            triggerScenes: ["地方时", "区时", "经度差", "时间计算"],
            confusions: ["东加西减的方向判断", "时区与区时的换算", "日界线两侧的日期变化"],
            commonTraps: ["西边的时间比东边早（数值大）", "跨过日界线忘记改日期"],
            sampleAnswerSentences: ["甲地位于东经120度，地方时为12点；乙地位于东经90度，在甲地西侧，经度差30度即2小时，所以乙地地方时为10点。", "北京时间是东八区的区时，即东经120度的地方时。"],
            reciteChecklist: ["经度与时间换算", "东早西晚原则", "时区计算方法", "日界线两侧日期变化"]
        ),
        "k0501": KnowledgeExplanation(
            mustRecite: ["近地面受热空气上升形成低压", "近地面冷却空气下沉形成高压", "同一水平面上空气由高压流向低压"],
            plainExplanation: "热力环流是大气运动最简单的形式，根本原因是地面冷热不均。受热地区空气上升，近地面形成低压、高空形成高压；冷却地区空气下沉，近地面形成高压、高空形成低压。注意：高压低压是相对于同一水平面而言的，垂直方向上永远是近地面气压高于高空。",
            answerTemplate: ["找出冷热不均的区域", "判断气流上升或下沉", "确定近地面高低压", "画出气流运动方向"],
            triggerScenes: ["热力环流", "气压", "风", "冷热不均"],
            confusions: ["高低压的判断必须在同一水平面", "上升气流对应近地面低压，不是高压", "气温高的地方近地面气压低"],
            commonTraps: ["认为气温高的地方气压高", "把高空的高低压当成近地面的", "认为空气总是由高压流向低压（忽略垂直方向）"],
            sampleAnswerSentences: ["城市人口密集、人为热多，气温高于郊区，近地面形成低压，风从郊区吹向城市，形成城市热岛环流。", "白天山坡升温快，气流上升，谷底空气上升补充，风从谷底吹向山坡，形成谷风。"],
            reciteChecklist: ["热力环流形成过程", "高低压判断", "常见热力环流实例", "气压与气温关系"]
        ),
        "k0601": KnowledgeExplanation(
            mustRecite: ["气候成因五因子：纬度、大气环流、海陆位置、地形、洋流", "纬度位置决定热量带", "大气环流决定降水格局"],
            plainExplanation: "分析气候成因要从五个角度组织答案，形成完整的因果链。纬度位置影响太阳高度角和昼夜长短，决定气温高低；大气环流（气压带风带、季风）决定降水多少和季节分配；海陆位置影响气温年较差和降水；地形影响气温（海拔高气温低）和降水（迎风坡多雨）；洋流影响沿岸气候（暖流增温增湿，寒流降温减湿）。",
            answerTemplate: ["先定纬度位置（热量带）", "再看大气环流（气压带风带/季风）", "结合海陆位置（大陆东西岸）", "补充地形和洋流的影响"],
            triggerScenes: ["气候成因", "气温", "降水", "影响因素"],
            confusions: ["纬度和大气环流共同影响，不能只写一个", "暖流增温增湿、寒流降温减湿容易记反", "迎风坡和背风坡的降水差异"],
            commonTraps: ["只写纬度不写大气环流", "把暖流的影响当成寒流", "忽略地形对气候的影响"],
            sampleAnswerSentences: ["该地位于北纬30度-40度大陆西岸，夏季受副热带高压控制炎热干燥，冬季受西风带控制温和多雨，形成地中海气候。", "欧洲西部温带海洋性气候分布广，原因是：常年受西风带控制，北大西洋暖流增温增湿，平原地形有利于西风深入内陆。"],
            reciteChecklist: ["气候成因五因子", "气压带风带对气候的影响", "洋流对气候的影响", "地形对气候的影响"]
        )
    ]

    private static func node(_ id: String,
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

    private static func kp(_ id: String,
                           _ title: String,
                           _ detail: String,
                           _ grade: ImportanceGrade,
                           _ cardType: MemoryCardType,
                           _ pitfall: String? = nil,
                           _ keywords: [String] = []) -> KnowledgePoint {
        let explanation = deepExplanations[id] ?? KnowledgeExplanation(
            mustRecite: [detail],
            plainExplanation: defaultExplanation(for: title, keywords: keywords),
            answerTemplate: ["定位区域与题型", "列出关键地理要素", "写清因果过程", "回扣材料和设问"],
            triggerScenes: keywords,
            confusions: pitfall.map { [$0] } ?? [],
            commonTraps: pitfall.map { [$0] } ?? [],
            sampleAnswerSentences: ["从\(keywords.first ?? title)角度看，材料所示现象受\(title)影响，应结合区域背景具体分析。"],
            reciteChecklist: keywords.isEmpty ? [title] : keywords
        )

        return KnowledgePoint(id: id,
                       title: title,
                       detail: detail,
                       grade: grade,
                       cardType: cardType,
                       pitfall: pitfall,
                       keywords: keywords,
                       explanation: explanation)
    }

    private static func defaultExplanation(for title: String, keywords: [String]) -> String {
        let keywordText = keywords.isEmpty ? "相关地理概念" : keywords.joined(separator: "、")
        return "掌握\(title)的关键是抓住\(keywordText)等核心概念。先识别题目中的触发词，再结合区域背景和材料信息，用地理术语组织成因果链作答。注意不要只背结论，要理解过程和原理。"
    }
}

enum QuestionBank {
    static let generated: [GeographyQuestion] = MainLineData.nodes.flatMap { node in
        node.knowledgePoints.flatMap { point in
            (0..<questionCount(for: point.grade)).map { index in
                GeographyQuestion(id: "q_\(node.id)_\(point.id)_\(index)",
                                  nodeId: node.id,
                                  knowledgeId: point.id,
                                  topic: node.topic,
                                  stage: node.stage,
                                  prompt: generatedPrompt(point: point, node: node, variant: index),
                                  options: generatedOptions(point: point, node: node, variant: index),
                                  answerIndex: 0,
                                  explanation: generatedExplanation(point: point, node: node, variant: index),
                                  trapTags: generatedTrapTags(point: point, node: node, variant: index),
                                  weapon: node.weaponUnlocked)
            }
        }
    }

    static var all: [GeographyQuestion] { AuthoredQuestionData.all + generated }

    static func question(id: String) -> GeographyQuestion? {
        all.first { $0.id == id }
    }

    static func questions(nodeId: String) -> [GeographyQuestion] {
        all.filter { $0.nodeId == nodeId }
    }

    static func questionCount(for grade: ImportanceGrade) -> Int {
        switch grade {
        case .s: return 3
        case .a: return 2
        case .b, .c: return 1
        }
    }

    static func premiumExplanation(for question: GeographyQuestion) -> String {
        guard let point = MainLineData.knowledge(id: question.knowledgeId),
              let node = MainLineData.node(id: question.nodeId) else {
            return question.explanation
        }

        let correct = question.options.indices.contains(question.answerIndex) ? question.options[question.answerIndex] : "正确选项"
        let answerLetter = question.options.indices.contains(question.answerIndex)
            ? String(UnicodeScalar(65 + question.answerIndex)!)
            : "?"
        let trigger = point.keywords.first ?? point.title
        return [
            "明确答案：\(answerLetter)。\(correct)",
            "秒判口令：看到“\(trigger)”先调 \(point.title)，不要先凭常识下结论。",
            "为什么选：\(correct)。\(question.explanation)",
            "为什么错：其余选项通常错在忽略图例/单位、偷换区域背景、把单因素当成完整因果，或使用“必然、所有、唯一”这类绝对化判断。",
            "高分迁移：本题属于“\(node.title)”链条，考场上按“定位材料 -> 抓触发词 -> 写因果/限制 -> 回扣设问”处理。"
        ].joined(separator: "\n")
    }

    private static func generatedPrompt(point: KnowledgePoint, node: LearningNode, variant: Int) -> String {
        switch variant % 3 {
        case 0:
            return "材料出现“\(point.keywords.first ?? point.title)”信息时，判断\(point.title)最应优先抓住哪一点？"
        case 1:
            return "关于\(point.title)的高考判读，下列哪项最容易成为正确推理的依据？"
        default:
            return "某题考查\(node.title)，需要调用\(point.title)。下列作答思路最稳妥的是？"
        }
    }

    private static func generatedOptions(point: KnowledgePoint, node: LearningNode, variant: Int) -> [String] {
        switch variant % 3 {
        case 0:
            return [
                "先识别\(point.keywords.first ?? point.title)等触发词，再结合材料限定分析。",
                "看到相关地名即可直接套用熟悉结论，不必读图例和材料。",
                "只从单一因素解释即可，综合题无需写因果过程。",
                "区域差异通常不影响答案，可以使用同一发展模式。"
            ]
        case 1:
            return [
                point.detail,
                "所有地理现象都只受自然条件影响，人类活动可忽略。",
                "图表题只看曲线形状，不需要看单位、图例和坐标轴。",
                "措施题越宏观越好，不必对应材料中的具体问题。"
            ]
        default:
            return [
                "按“定位区域与题型 -> 提取关键要素 -> 写清因果链 -> 回扣材料”组织答案。",
                "先背完整模板，再尽量不引用材料，避免被材料限制。",
                "优先写结论，形成条件和中间过程可以省略。",
                "只写优势，不写限制和风险，答案更简洁。"
            ]
        }
    }

    private static func generatedExplanation(point: KnowledgePoint, node: LearningNode, variant: Int) -> String {
        switch variant % 3 {
        case 0:
            return "\(point.title)要先看触发词和材料限定，再放入\(node.title)的题型背景中判断。\(point.detail) 选项若跳过材料、只凭常识或单一因素判断，通常就是陷阱。"
        case 1:
            return "\(point.detail) 高考不只考记忆，还考能否把这句话转成读图、定位和因果判断。"
        default:
            return "高分答案不能只背结论，要把\(point.title)写成材料信息、地理术语和因果链；如果设问是评价或措施，还要补限制、风险和可执行路径。"
        }
    }

    private static func generatedTrapTags(point: KnowledgePoint, node: LearningNode, variant: Int) -> [String] {
        let base = point.commonTrapLines
        if !base.isEmpty { return base }
        switch variant % 3 {
        case 0: return ["材料限定"]
        case 1: return ["图例单位"]
        default: return ["空套模板"]
        }
    }
}

enum SubjectiveQuestionData {
    static let generated: [SubjectiveQuestion] = MainLineData.nodes.flatMap { node in
        node.knowledgePoints.map { point in
            SubjectiveQuestion(id: "sq_\(node.id)_\(point.id)",
                               nodeId: node.id,
                               knowledgeId: point.id,
                               grade: point.grade,
                               questionType: generatedType(for: point),
                               score: generatedScore(for: point.grade),
                               material: generatedMaterial(point: point, node: node),
                               prompt: generatedPrompt(point: point),
                               answerPoints: generatedAnswerPoints(point: point, node: node),
                               diagnostics: generatedDiagnostics(point: point))
        }
    }

    static var all: [SubjectiveQuestion] { AuthoredSubjectiveQuestionData.all.map { enhanced($0) } + generated }

    static func questions(knowledgeId: String) -> [SubjectiveQuestion] {
        all.filter { $0.knowledgeId == knowledgeId }
    }

    static func enhanced(_ question: SubjectiveQuestion, score: Int? = nil) -> SubjectiveQuestion {
        let answerPoints = question.answerPoints.enumerated().map { index, point in
            if point.contains("采分点") || point.contains("高分句") || point.contains("材料") {
                return point
            }
            return "采分点\(index + 1)：\(point)"
        }
        let enrichedAnswers = answerPoints.contains { $0.contains("高分句") }
            ? answerPoints
            : answerPoints + ["高分句：先引用材料中的区域、图表或关键词，再用地理术语写清因果链，最后回扣设问限定。"]

        var diagnostics = question.diagnostics
        if !diagnostics.contains(where: { $0.contains("材料") || $0.contains("图例") || $0.contains("单位") }) {
            diagnostics.insert("是否贴材料、读图例和单位，而不是空套模板", at: 0)
        }

        return SubjectiveQuestion(id: question.id,
                                  nodeId: question.nodeId,
                                  knowledgeId: question.knowledgeId,
                                  grade: question.grade,
                                  questionType: question.questionType,
                                  score: score ?? question.score,
                                  material: question.material,
                                  prompt: question.prompt,
                                  answerPoints: enrichedAnswers,
                                  diagnostics: diagnostics)
    }

    private static func generatedType(for point: KnowledgePoint) -> SubjectiveQuestionType {
        switch point.cardType {
        case .formula, .process: return .cause
        case .template: return point.grade == .s ? .measure : .evaluation
        case .map: return .comparison
        case .boundary: return .evaluation
        }
    }

    private static func generatedScore(for grade: ImportanceGrade) -> Int {
        switch grade {
        case .s: return 14
        case .a: return 12
        case .b, .c: return 10
        }
    }

    private static func generatedMaterial(point: KnowledgePoint, node: LearningNode) -> String {
        let triggerText = point.keywords.isEmpty ? point.title : point.keywords.joined(separator: "、")
        return "材料给出某区域的位置图、统计图和文字说明，其中反复出现“\(triggerText)”等信号；图中还呈现自然条件、人类活动或区域发展路径的变化。该题要求把\(node.title)中的知识迁移到具体材料。"
    }

    private static func generatedPrompt(point: KnowledgePoint) -> String {
        switch generatedType(for: point) {
        case .cause:
            return "结合材料，分析与\(point.title)有关地理现象的形成过程。"
        case .measure:
            return "结合材料，提出利用\(point.title)解决区域问题的高分措施。"
        case .impact:
            return "结合材料，说明\(point.title)对区域发展的影响。"
        case .evaluation:
            return "结合材料，评价与\(point.title)有关做法的合理性与风险。"
        case .comparison:
            return "结合材料，比较不同区域或时段在\(point.title)上的差异，并说明依据。"
        }
    }

    private static func generatedAnswerPoints(point: KnowledgePoint, node: LearningNode) -> [String] {
        let trigger = point.keywords.first ?? point.title
        let type = generatedType(for: point)
        let opener: String
        switch type {
        case .cause:
            opener = "采分点1：先定位\(node.topic.name)背景，指出材料中的“\(trigger)”是触发信号。"
        case .measure:
            opener = "采分点1：措施必须针对材料问题，不能只写“加强管理、合理规划”这类空话。"
        case .impact:
            opener = "采分点1：影响题先分有利/不利、短期/长期或自然/人文两个方向。"
        case .evaluation:
            opener = "采分点1：先亮明合理性，再写限制与风险，形成利弊兼顾。"
        case .comparison:
            opener = "采分点1：比较题必须同指标、同时间口径，先说差异再解释原因。"
        }

        return [
            opener,
            "采分点2：调用\(point.title)的核心原理：\(point.detail)",
            "采分点3：把材料信息写进因果链，表达为“由于……条件，经过……过程，导致……结果”。",
            "高分句：从“\(trigger)”看，该区域的\(point.title)不是孤立现象，而是受位置、过程和人类活动共同影响，应回扣图表信息具体说明。",
            "压轴提醒：若设问出现评价、措施、可持续，必须补上限制因素、生态约束或优化方向。"
        ]
    }

    private static func generatedDiagnostics(point: KnowledgePoint) -> [String] {
        [
            "是否先读图例、单位、方向、时间和区域位置",
            "是否把“\(point.keywords.first ?? point.title)”写成材料落点",
            "是否有地理术语 + 因果过程 + 结果影响",
            "是否避免空套模板，至少引用一个材料信息",
            "是否补充限制、风险或反向条件"
        ]
    }
}

enum MemoryData {
    static let all: [MemoryCard] = MainLineData.allKnowledgePoints.map { point in
        MemoryCard(id: "mc_\(point.id)",
                   knowledgeId: point.id,
                   type: point.cardType,
                   grade: point.grade,
                   front: point.title,
                   back: point.detail,
                   mode: point.grade == .s ? .apply : .recognize)
    }

    static func highWeight(limit: Int) -> [MemoryCard] {
        Array(all.sorted { $0.grade > $1.grade }.prefix(limit))
    }

    static func cards(type: MemoryCardType) -> [MemoryCard] {
        all.filter { $0.type == type }
    }
}

enum ConceptGraphData {
    static let nodes: [ConceptNode] = [
        ConceptNode(id: "c_map", title: "空间定位", subtitle: "经纬度、海陆位置、区域轮廓", grade: .s, topic: .juniorEarthMap, triggerWords: ["经纬度", "位置", "比例尺"]),
        ConceptNode(id: "c_climate", title: "气候成因", subtitle: "纬度、环流、海陆、地形、洋流", grade: .s, topic: .atmosphere, triggerWords: ["气温", "降水", "季风"]),
        ConceptNode(id: "c_water", title: "水文地貌", subtitle: "补给、侵蚀、搬运、堆积", grade: .s, topic: .hydrologyLandform, triggerWords: ["流量", "汛期", "冲积扇"]),
        ConceptNode(id: "c_location", title: "区位分析", subtitle: "自然基础与社会经济效率", grade: .s, topic: .industryTransport, triggerWords: ["农业", "工业", "交通"]),
        ConceptNode(id: "c_region", title: "区域发展", subtitle: "优势、限制、路径、生态约束", grade: .s, topic: .regionalDevelopment, triggerWords: ["流域", "城市群", "因地制宜"]),
        ConceptNode(id: "c_answer", title: "综合题表达", subtitle: "题型、材料、模板、区域限定", grade: .s, topic: .sprint, triggerWords: ["分析", "评价", "措施"])
    ]

    static let edges: [ConceptEdge] = [
        ConceptEdge(id: "e_map_climate", from: "c_map", to: "c_climate", relation: "位置决定热量、水分和环流背景"),
        ConceptEdge(id: "e_climate_water", from: "c_climate", to: "c_water", relation: "降水与气温影响河流补给和地貌过程"),
        ConceptEdge(id: "e_water_region", from: "c_water", to: "c_region", relation: "流域开发必须统筹水文、灾害与生态"),
        ConceptEdge(id: "e_location_region", from: "c_location", to: "c_region", relation: "产业区位塑造区域发展路径"),
        ConceptEdge(id: "e_region_answer", from: "c_region", to: "c_answer", relation: "综合题要把区域特征写进答案")
    ]

    static func related(to id: String) -> [ConceptEdge] {
        edges.filter { $0.from == id || $0.to == id }
    }

    static func concept(id: String) -> ConceptNode? {
        nodes.first { $0.id == id }
    }
}

enum WeaponGuideData {
    static let all: [WeaponGuide] = GeographyWeapon.allCases.map { weapon in
        WeaponGuide(weapon: weapon,
                    tagline: tagline(for: weapon),
                    whenToUse: whenToUse(for: weapon),
                    steps: steps(for: weapon),
                    exampleCaseId: "case_\(weapon.rawValue)")
    }

    static func guide(for weapon: GeographyWeapon) -> WeaponGuide? {
        all.first { $0.weapon == weapon }
    }

    private static func tagline(for weapon: GeographyWeapon) -> String {
        switch weapon {
        case .coordinateLocator: return "先定位置，后谈原因"
        case .scaleCompass: return "方向距离不丢基础分"
        case .isolineDecoder: return "读数值、看疏密、判弯曲"
        case .earthMovementClock: return "时间和昼夜按太阳直射点推"
        case .climateCauseChain: return "五因子拆气候"
        case .weatherSystemSketch: return "气压风向降水画成链"
        case .riverFeatureMatrix: return "水文特征逐项得分"
        case .landformProcessChain: return "过程决定地貌形态"
        case .regionLocator: return "经纬海陆特征四步定位"
        case .locationFactorMatrix: return "自然基础加社会经济效率"
        case .industryChain: return "成本市场技术政策联动"
        case .urbanPopulationModel: return "人口城市看推拉力和功能分区"
        case .humanLandCoordination: return "开发保护一起写"
        case .chartTrapFilter: return "单位图例异常点先排雷"
        case .materialSlicer: return "一句材料切一个得分点"
        case .answerTemplate: return "模板必须贴材料"
        }
    }

    private static func whenToUse(for weapon: GeographyWeapon) -> [String] {
        ["题干出现\(weapon.name)相关图表或材料", "选项存在因果链、区域限定或图表单位差异", "综合题需要快速组织得分角度"]
    }

    private static func steps(for weapon: GeographyWeapon) -> [String] {
        ["读设问，确定题型", "读图例、单位、位置和材料关键词", "按自然/人文/区域限定列角度", "写出因果链并回扣材料"]
    }
}
