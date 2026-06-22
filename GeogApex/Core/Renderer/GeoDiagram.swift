import Foundation

/// Declarative spec for a地理示意图，由 GeoDiagramView 渲染成抽象矢量图（不含真实国界/海岸线，
/// 规避地图审图合规风险）。内容作者只需要提供数据，不用写 Canvas 代码。
struct GeoDiagram: Codable, Identifiable, Equatable {
    let id: String
    var title: String = ""
    var caption: String = ""
    let kind: GeoDiagramKind
}

enum GeoDiagramKind: Codable, Equatable {
    case isolineContour(IsolineContourSpec)
    case climateChart(ClimateChartSpec)
    case thermalCirculation(ThermalCirculationSpec)
}

/// 等值线示意图：一组行列网格数值，渲染时按数值插值画出等值线。
struct IsolineContourSpec: Codable, Equatable {
    var gridValues: [[Double]]
    var unit: String
    var highlightThreshold: Double? = nil
}

/// 气温-降水图：12 个月的气温和降水柱状/折线组合图。
struct ClimateChartSpec: Codable, Equatable {
    var monthlyTempC: [Double]
    var monthlyPrecipMM: [Double]
    var hemisphereFlipped: Bool = false
}

/// 热力环流示意图：两侧冷热对比 + 气流箭头。
struct ThermalCirculationSpec: Codable, Equatable {
    var leftLabel: String
    var rightLabel: String
    var leftIsWarmer: Bool
}
