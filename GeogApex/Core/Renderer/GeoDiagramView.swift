import SwiftUI

/// 渲染 GeoDiagram。每种 GeoDiagramKind 对应一个私有的 Canvas 子视图，纯粹依据 spec 数据画图，
/// 不含真实国界/海岸线，避免地图审图合规风险。
struct GeoDiagramView: View {
    let diagram: GeoDiagram

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            if !diagram.title.isEmpty {
                Text(diagram.title)
                    .font(AppFont.cardTitle)
                    .foregroundColor(.primary)
            }

            Group {
                switch diagram.kind {
                case .isolineContour(let spec):
                    IsolineContourCanvas(spec: spec)
                case .climateChart(let spec):
                    ClimateChartCanvas(spec: spec)
                case .thermalCirculation(let spec):
                    ThermalCirculationCanvas(spec: spec)
                case .dualSeriesChart(let spec):
                    DualSeriesChartCanvas(spec: spec)
                case .populationPyramid(let spec):
                    PopulationPyramidCanvas(spec: spec)
                }
            }
            .frame(height: 180)
            .frame(maxWidth: .infinity)
            .background(Color.apexBackground)
            .clipShape(RoundedRectangle(cornerRadius: Radius.inner))

            if !diagram.caption.isEmpty {
                Text(diagram.caption)
                    .font(AppFont.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(Spacing.md)
        .background(Color.apexCardSurface)
        .clipShape(RoundedRectangle(cornerRadius: Radius.card))
    }
}

private struct IsolineContourCanvas: View {
    let spec: IsolineContourSpec

    var body: some View {
        Canvas { context, size in
            let rows = spec.gridValues.count
            guard rows > 1, let cols = spec.gridValues.first?.count, cols > 1 else { return }
            let values = spec.gridValues.flatMap { $0 }
            guard let minValue = values.min(), let maxValue = values.max(), maxValue > minValue else { return }

            let cellW = size.width / CGFloat(cols - 1)
            let cellH = size.height / CGFloat(rows - 1)

            for r in 0..<rows {
                for c in 0..<cols {
                    let value = spec.gridValues[r][c]
                    let t = (value - minValue) / (maxValue - minValue)
                    let point = CGPoint(x: CGFloat(c) * cellW, y: CGFloat(r) * cellH)
                    let isHighlight = spec.highlightThreshold.map { value >= $0 } ?? false
                    let color = Color(hue: 0.62 - 0.62 * t, saturation: 0.55, brightness: 0.85)
                    context.fill(
                        Path(ellipseIn: CGRect(x: point.x - 10, y: point.y - 10, width: 20, height: 20)),
                        with: .color(color.opacity(isHighlight ? 0.95 : 0.55))
                    )
                    context.draw(
                        Text(formatted(value)).font(.system(size: 9)),
                        at: CGPoint(x: point.x, y: point.y - 16)
                    )
                }
            }

            // 连接同一行/列的点，示意"等值线网格"而非真实地图
            for r in 0..<rows {
                var path = Path()
                path.move(to: CGPoint(x: 0, y: CGFloat(r) * cellH))
                path.addLine(to: CGPoint(x: size.width, y: CGFloat(r) * cellH))
                context.stroke(path, with: .color(.secondary.opacity(0.15)))
            }
            for c in 0..<cols {
                var path = Path()
                path.move(to: CGPoint(x: CGFloat(c) * cellW, y: 0))
                path.addLine(to: CGPoint(x: CGFloat(c) * cellW, y: size.height))
                context.stroke(path, with: .color(.secondary.opacity(0.15)))
            }
        }
        .padding(Spacing.lg)
    }

    private func formatted(_ value: Double) -> String {
        value.truncatingRemainder(dividingBy: 1) == 0 ? String(Int(value)) : String(format: "%.1f", value)
    }
}

private struct ClimateChartCanvas: View {
    let spec: ClimateChartSpec

    var body: some View {
        Canvas { context, size in
            let months = min(spec.monthlyTempC.count, spec.monthlyPrecipMM.count, 12)
            guard months > 0 else { return }
            let colW = size.width / CGFloat(months)
            let maxPrecip = max(spec.monthlyPrecipMM.max() ?? 1, 1)
            let tempRange = ((spec.monthlyTempC.min() ?? 0) - 5)...((spec.monthlyTempC.max() ?? 0) + 5)
            let tempSpan = max(tempRange.upperBound - tempRange.lowerBound, 1)

            // 降水柱状图
            for i in 0..<months {
                let h = CGFloat(spec.monthlyPrecipMM[i] / maxPrecip) * size.height * 0.8
                let rect = CGRect(x: CGFloat(i) * colW + colW * 0.2, y: size.height - h, width: colW * 0.6, height: h)
                context.fill(Path(rect), with: .color(.apexStarBlue.opacity(0.55)))
            }

            // 气温折线图
            var tempPath = Path()
            for i in 0..<months {
                let t = CGFloat((spec.monthlyTempC[i] - tempRange.lowerBound) / tempSpan)
                let point = CGPoint(x: CGFloat(i) * colW + colW / 2, y: size.height * (1 - t) * 0.9)
                if i == 0 { tempPath.move(to: point) } else { tempPath.addLine(to: point) }
                context.fill(Path(ellipseIn: CGRect(x: point.x - 3, y: point.y - 3, width: 6, height: 6)), with: .color(.apexLava))
            }
            context.stroke(tempPath, with: .color(.apexLava), lineWidth: 2)
        }
        .padding(Spacing.lg)
    }
}

private struct ThermalCirculationCanvas: View {
    let spec: ThermalCirculationSpec

    var body: some View {
        Canvas { context, size in
            let midX = size.width / 2
            let warmX = spec.leftIsWarmer ? size.width * 0.22 : size.width * 0.78
            let coolX = spec.leftIsWarmer ? size.width * 0.78 : size.width * 0.22

            // 受热侧上升箭头（低压），冷却侧下沉箭头（高压）
            drawVerticalArrow(context: context, x: warmX, from: size.height * 0.85, to: size.height * 0.2, color: .apexLava)
            drawVerticalArrow(context: context, x: coolX, from: size.height * 0.2, to: size.height * 0.85, color: .apexStarBlue)

            // 高空和近地面的水平气流
            drawHorizontalArrow(context: context, y: size.height * 0.15, from: warmX, to: coolX, color: .secondary)
            drawHorizontalArrow(context: context, y: size.height * 0.9, from: coolX, to: warmX, color: .secondary)

            context.draw(Text(spec.leftLabel).font(.caption), at: CGPoint(x: size.width * 0.22, y: size.height * 0.5))
            context.draw(Text(spec.rightLabel).font(.caption), at: CGPoint(x: size.width * 0.78, y: size.height * 0.5))
            _ = midX
        }
        .padding(Spacing.lg)
    }

    private func drawVerticalArrow(context: GraphicsContext, x: CGFloat, from: CGFloat, to: CGFloat, color: Color) {
        var path = Path()
        path.move(to: CGPoint(x: x, y: from))
        path.addLine(to: CGPoint(x: x, y: to))
        context.stroke(path, with: .color(color), lineWidth: 2)
        let dir: CGFloat = to < from ? -1 : 1
        var head = Path()
        head.move(to: CGPoint(x: x - 5, y: to - dir * 8))
        head.addLine(to: CGPoint(x: x, y: to))
        head.addLine(to: CGPoint(x: x + 5, y: to - dir * 8))
        context.stroke(head, with: .color(color), lineWidth: 2)
    }

    private func drawHorizontalArrow(context: GraphicsContext, y: CGFloat, from: CGFloat, to: CGFloat, color: Color) {
        var path = Path()
        path.move(to: CGPoint(x: from, y: y))
        path.addLine(to: CGPoint(x: to, y: y))
        context.stroke(path, with: .color(color), lineWidth: 1.5)
        let dir: CGFloat = to < from ? -1 : 1
        var head = Path()
        head.move(to: CGPoint(x: to - dir * 8, y: y - 5))
        head.addLine(to: CGPoint(x: to, y: y))
        head.addLine(to: CGPoint(x: to - dir * 8, y: y + 5))
        context.stroke(head, with: .color(color), lineWidth: 1.5)
    }
}

private struct DualSeriesChartCanvas: View {
    let spec: DualSeriesChartSpec

    var body: some View {
        Canvas { context, size in
            let count = spec.xLabels.count
            guard count > 1 else { return }
            let colW = size.width / CGFloat(count - 1)
            let allValues = spec.seriesA + (spec.seriesB ?? [])
            guard let minV = allValues.min(), let maxV = allValues.max(), maxV > minV else { return }
            let span = maxV - minV

            func path(for series: [Double]) -> Path {
                var path = Path()
                for (i, v) in series.enumerated() {
                    let t = CGFloat((v - minV) / span)
                    let point = CGPoint(x: CGFloat(i) * colW, y: size.height * (1 - t) * 0.85 + size.height * 0.05)
                    if i == 0 { path.move(to: point) } else { path.addLine(to: point) }
                }
                return path
            }

            context.stroke(path(for: spec.seriesA), with: .color(.apexLava), lineWidth: 2)
            if let seriesB = spec.seriesB {
                context.stroke(path(for: seriesB), with: .color(.apexStarBlue), lineWidth: 2)
            }

            context.draw(Text(spec.seriesALabel).font(.system(size: 9)).foregroundColor(.apexLava), at: CGPoint(x: size.width * 0.15, y: size.height * 0.08))
            if let labelB = spec.seriesBLabel {
                context.draw(Text(labelB).font(.system(size: 9)).foregroundColor(.apexStarBlue), at: CGPoint(x: size.width * 0.15, y: size.height * 0.18))
            }
        }
        .padding(Spacing.lg)
    }
}

private struct PopulationPyramidCanvas: View {
    let spec: PopulationPyramidSpec

    var body: some View {
        Canvas { context, size in
            let rows = spec.ageGroups.count
            guard rows > 0 else { return }
            let rowH = size.height / CGFloat(rows)
            let maxValue = max((spec.malePercentages + spec.femalePercentages).max() ?? 1, 0.1)
            let midX = size.width / 2
            let halfWidth = size.width * 0.42

            for (i, _) in spec.ageGroups.enumerated() {
                let y = CGFloat(i) * rowH + rowH / 2
                let maleW = CGFloat(spec.malePercentages[i] / maxValue) * halfWidth
                let femaleW = CGFloat(spec.femalePercentages[i] / maxValue) * halfWidth
                context.fill(Path(CGRect(x: midX - maleW, y: y - rowH * 0.35, width: maleW, height: rowH * 0.7)), with: .color(.apexStarBlue.opacity(0.7)))
                context.fill(Path(CGRect(x: midX, y: y - rowH * 0.35, width: femaleW, height: rowH * 0.7)), with: .color(.apexLava.opacity(0.7)))
            }

            var axis = Path()
            axis.move(to: CGPoint(x: midX, y: 0))
            axis.addLine(to: CGPoint(x: midX, y: size.height))
            context.stroke(axis, with: .color(.secondary.opacity(0.4)))
        }
        .padding(Spacing.lg)
    }
}
