import Foundation

// 选择性必修2：区域发展
extension MainLineData {
    static let elective2Nodes: [LearningNode] = [
        node("n13", 13, .elective, .regionalDevelopment, "区域发展与因地制宜", "区域题先定优势限制，再选发展路径", .regionLocator, [
            kp("k1301", "区域发展分析", "区域发展要评价资源环境承载力、区位条件、产业基础、生态约束和开放联系。", .s, .template, nil, ["区域发展", "承载力"]),
            kp("k1302", "因地制宜", "发展措施要匹配区域资源禀赋和生态环境，不能照搬其他地区模式。", .s, .boundary, nil, ["因地制宜", "生态约束"])
        ]),
        node("n14", 14, .elective, .regionalDevelopment, "流域开发与生态修复", "上中下游分段分析资源、灾害、产业和生态", .humanLandCoordination, [
            kp("k1401", "流域综合开发", "流域开发要统筹水能、航运、灌溉、防洪、供水、旅游和生态保护。", .s, .template, nil, ["流域", "综合开发"]),
            kp("k1402", "水土流失治理", "水土流失治理需工程措施、生物措施和农业技术措施结合。", .a, .template, nil, ["水土流失", "治理"])
        ])
    ]
}
