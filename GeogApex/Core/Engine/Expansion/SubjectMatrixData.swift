import Foundation

enum SubjectMatrixData {
    static let all: [SubjectResponsibility] = [
        SubjectResponsibility(id: "factor_nature", title: "自然条件", role: "地理现象的基础约束", canDo: ["解释气候、水文、地貌和农业基础", "提供资源、生态和灾害背景", "限定区域发展上限"], cannotDo: ["不能替代市场、交通和政策分析", "不能忽视时间变化"], triggerWords: ["地形", "气候", "水源", "土壤"], knowledgeIds: ["k0601", "k0701", "k0901", "k1101"]),
        SubjectResponsibility(id: "factor_location", title: "区位条件", role: "产业和城市布局的核心框架", canDo: ["分析市场、交通、劳动力和技术", "解释农业、工业、服务业布局", "判断产业转移方向"], cannotDo: ["不能只写自然因素", "不能脱离区域尺度"], triggerWords: ["市场", "交通", "劳动力", "技术"], knowledgeIds: ["k1002", "k1101", "k1201", "k1202"]),
        SubjectResponsibility(id: "factor_region", title: "区域背景", role: "限定答案适用范围", canDo: ["定位经纬度、海陆和区域特征", "判断优势、限制和发展路径", "连接国家战略与地方条件"], cannotDo: ["不能照搬其他区域模式", "不能忽视生态承载力"], triggerWords: ["区域", "流域", "城市群", "因地制宜"], knowledgeIds: ["k0301", "k1301", "k1302", "k1401"]),
        SubjectResponsibility(id: "factor_human", title: "人类活动", role: "改变地理过程并产生人地关系", canDo: ["分析开发、利用、治理和保护", "评价经济、社会、生态影响", "提出可执行措施"], cannotDo: ["不能只写经济收益", "不能突破资源环境承载力"], triggerWords: ["开发", "治理", "产业", "生态"], knowledgeIds: ["k0901", "k1402", "k1501", "k1802"])
    ]
}
