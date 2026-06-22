import Foundation

// 选择性必修1：自然地理基础深化 + 图表判读方法（等值线、统计图判读跨章节通用技能）
extension MainLineData {
    static let elective1Nodes: [LearningNode] = [
        node("n16", 16, .elective, .mapChart, "等值线与统计图判读", "先读图例坐标，再判断趋势、差值和异常点", .isolineDecoder, [
            kp("k1601", "等值线判读", "等值线密集表示变化快，弯曲方向常反映高低值或影响因素。", .s, .map, "不要只凭线条疏密判断高低，必须先看数值。", ["等值线", "疏密", "弯曲"]),
            kp("k1602", "统计图判读", "统计图先看标题、图例、单位和坐标轴，再读变化趋势、峰值、谷值和结构占比。", .s, .map, nil, ["统计图", "趋势", "单位"])
        ])
    ]
}
