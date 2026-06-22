import Foundation

// 必修2：人文地理（人口与城市、农业、工业交通）
extension MainLineData {
    static let required2Nodes: [LearningNode] = [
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
        ])
    ]
}
