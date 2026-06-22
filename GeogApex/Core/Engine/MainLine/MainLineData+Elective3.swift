import Foundation

// 选择性必修3：资源、环境与国家安全
extension MainLineData {
    static let elective3Nodes: [LearningNode] = [
        node("n15", 15, .elective, .resourceSecurity, "资源能源与环境安全", "资源题看供需、调配、替代、效率和生态风险", .humanLandCoordination, [
            kp("k1501", "资源安全", "资源安全取决于资源禀赋、供给稳定性、需求强度、利用效率和国际市场风险。", .s, .template, nil, ["资源安全", "供需"]),
            kp("k1502", "双碳与能源结构", "能源转型要提高非化石能源比重，提升能效，并兼顾安全、成本和区域差异。", .a, .process, nil, ["双碳", "能源结构"])
        ])
    ]
}
