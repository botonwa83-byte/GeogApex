import SwiftUI

enum Stage: String, Codable, CaseIterable, Identifiable {
    case junior
    case required
    case elective
    case sprint

    var id: String { rawValue }

    var title: String {
        switch self {
        case .junior: return "初中 · 空间底盘"
        case .required: return "高中必修 · 自然与人文"
        case .elective: return "选择性必修 · 区域与安全"
        case .sprint: return "冲刺 · 图表与综合题"
        }
    }

    var shortTitle: String {
        switch self {
        case .junior: return "初中"
        case .required: return "必修"
        case .elective: return "选必"
        case .sprint: return "冲刺"
        }
    }

    var mark: String {
        switch self {
        case .junior: return "基"
        case .required: return "核"
        case .elective: return "拓"
        case .sprint: return "战"
        }
    }

    var subtitle: String {
        switch self {
        case .junior: return "经纬网 · 中国世界 · 区域认知"
        case .required: return "地球运动 · 大气水文 · 人口产业"
        case .elective: return "区域发展 · 资源安全 · 图表判读"
        case .sprint: return "真题比例 · 综合题高分表达"
        }
    }

    var color: Color {
        switch self {
        case .junior: return .stageJunior
        case .required: return .stageRequired
        case .elective: return .stageElective
        case .sprint: return .stageSprint
        }
    }
}
