import SwiftUI

struct PromoView: View {
    let onStart: () -> Void

    var body: some View {
        ZStack {
            LinearGradient(colors: [.apexBlue, .apexTeal],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: Spacing.xl) {
                    Spacer(minLength: 32)

                    VStack(spacing: Spacing.sm) {
                        Image(systemName: "map.fill")
                            .font(.system(size: 56))
                            .foregroundColor(.white)
                        Text("地理登顶")
                            .font(.system(size: 34, weight: .black, design: .rounded))
                            .foregroundColor(.white)
                        Text("GeogApex · 地理制高点")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.85))
                    }

                    VStack(spacing: Spacing.sm) {
                        Text("解锁特殊能力")
                            .font(.caption).foregroundColor(.white.opacity(0.8))
                        Text("🏭 答案工厂")
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundColor(.apexGold)
                        Text("看穿采分点，把主观题从玄学变成踩点得分")
                            .font(.footnote)
                            .foregroundColor(.white.opacity(0.9))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, Spacing.xxl)
                    }
                    .padding(.vertical, Spacing.lg)
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(Radius.card)
                    .padding(.horizontal, Spacing.xl)

                    HStack(spacing: Spacing.xl) {
                        promoStat("\(MainLineData.nodes.count)", "主线关卡")
                        promoStat("\(SubjectiveQuestionData.all.count)", "精选题")
                        promoStat("\(TrapDrillData.all.count)", "排雷题")
                    }
                    .padding(.horizontal, Spacing.xl)

                    Spacer(minLength: 8)

                    VStack(spacing: Spacing.md) {
                        featureRow("map", "图表判读", "经纬、图例、单位、趋势先读准")
                        featureRow("scissors", "材料切片", "拆解材料，提取得分信息")
                        featureRow("text.append", "主观题模板", "区域限定 + 因果链 + 材料落点")
                        featureRow("exclamationmark.triangle", "选择题排雷", "定位、图表、因果倒置逐一清")
                    }
                    .padding(.horizontal, Spacing.xl)

                    Spacer(minLength: 20)

                    Button(action: onStart) {
                        HStack {
                            Text("进入制高点")
                                .font(.headline)
                            Image(systemName: "arrow.right")
                        }
                        .foregroundColor(.apexBlue)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: Radius.card, style: .continuous))
                    }
                    .padding(.horizontal, Spacing.xl)

                    Text("开发者 · Top King")
                        .font(.caption2)
                        .foregroundColor(.white.opacity(0.6))
                        .padding(.bottom, Spacing.xl)
                }
                .readableWidth(520)
                .frame(maxWidth: .infinity)
            }
        }
    }

    private func promoStat(_ value: String, _ label: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundColor(.white)
            Text(label)
                .font(.caption2)
                .foregroundColor(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity)
    }

    private func featureRow(_ icon: String, _ title: String, _ subtitle: String) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: icon)
                .font(.title3)
                .frame(width: 42, height: 42)
                .background(Color.white.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: Radius.inner, style: .continuous))
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(AppFont.cardTitle)
                    .foregroundColor(.white)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.82))
            }
            Spacer(minLength: 0)
        }
    }
}
