import Foundation

enum AnswerTemplateData {
    static let all: [AnswerTemplate] = [
        AnswerTemplate(id: "tpl_cause", title: "成因类", promptType: "原因、成因、为什么", structure: ["定位区域", "自然因素", "人文因素", "主导因素"], sentenceStarters: ["该地位于……", "受……影响", "同时……"], diagnostics: ["是否写区域位置", "是否分层", "是否有因果链"], sample: "该地位于大陆西岸副热带地区，受副热带高压和寒流影响，盛行下沉气流，水汽不易凝结，降水少。"),
        AnswerTemplate(id: "tpl_measure", title: "措施类", promptType: "措施、建议、如何", structure: ["针对问题", "工程/技术措施", "产业/管理措施", "生态约束"], sentenceStarters: ["针对……应……", "通过……提高……", "同时加强……"], diagnostics: ["措施是否对应问题", "是否可执行", "是否兼顾生态"], sample: "针对水资源短缺，应推广节水灌溉，调整作物结构，发展农产品加工，并控制绿洲开发强度。"),
        AnswerTemplate(id: "tpl_impact", title: "影响类", promptType: "影响、意义、作用", structure: ["有利影响", "不利影响", "短期长期", "区域差异"], sentenceStarters: ["有利于……", "可能导致……", "从长远看……"], diagnostics: ["是否双向评价", "是否区分对象", "是否写生态影响"], sample: "材料显示东部研发、中西部制造分工，产业转移有利于承接地增加就业和完善产业链，但也可能带来环境压力，需要提高准入门槛。"),
        AnswerTemplate(id: "tpl_evaluate", title: "评价类", promptType: "评价、利弊、是否合理", structure: ["亮明判断", "优势条件", "限制风险", "优化方向"], sentenceStarters: ["该做法具有合理性，因为……", "但需注意……", "应进一步……"], diagnostics: ["是否有判断", "是否利弊兼顾", "是否提出优化"], sample: "该地材料显示光照强但水资源紧张，发展特色农业具有合理性，但受水资源约束，应走节水、高附加值和生态保护并重路径。"),
        AnswerTemplate(id: "tpl_compare", title: "对比类", promptType: "比较、差异、相同点", structure: ["同指标", "逐项比较", "解释原因", "归纳结论"], sentenceStarters: ["与甲相比，乙……", "二者共同表现为……", "差异主要受……影响"], diagnostics: ["是否同口径比较", "是否写原因", "是否读单位"], sample: "材料中甲市服务业占比上升、人口增长放缓，乙市人口外流且第二产业下降，说明两市产业吸引力和发展阶段不同。")
    ]
}
