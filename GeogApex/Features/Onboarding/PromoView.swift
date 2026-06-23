import SwiftUI

// MARK: - 启动广告页（开头首页）：品牌 → 卖点 → 数据 → 开发者 → 版权 → 进入
// 设计严格对齐 ChemApex PromoView，保持 Apex 系列视觉和结构一致性，仅替换学科内容与配色。

struct PromoView: View {
    var onEnter: () -> Void

    @State private var appeared = false
    @State private var glow = false

    private let features: [(icon: String, color: Color, title: String, desc: String)] = [
        ("bolt.fill", .apexLava, "Boss 双解对决 · 降维秒杀", "每道压轴题给你一条「武器解」秒杀路径，常规解与武器解双解对照"),
        ("point.3.connected.trianglepath.dotted", .apexStarBlue, "概念星图", "知识点关系网络可视化，触发词关联考点，随登顶进度逐格点亮"),
        ("scissors", .apexMystery, "材料切片 · 答案工厂", "区域、要素、过程、图表、知识点五刀切材料，再输出像标准答案的句子"),
        ("text.append", .apexEmerald, "答题模板库", "成因、措施、影响、评价、对比五类模板，材料触发词和易错点全标注"),
        ("brain.head.profile", .apexGold, "错题本 + 智能复习", "艾宾浩斯间隔重复，答错自动收录、按曲线安排复盘"),
    ]

    private var bg: some View {
        LinearGradient(colors: [Color(UIColor(hex6: 0x0A1420)),
                                Color(UIColor(hex6: 0x142A3D)),
                                Color(UIColor(hex6: 0x0A1420))],
                       startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
    }

    var body: some View {
        ZStack {
            bg

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // Logo + 品牌
                    VStack(spacing: 14) {
                        ZStack {
                            Circle()
                                .fill(LinearGradient(colors: [.apexGold, .apexLava], startPoint: .topLeading, endPoint: .bottomTrailing))
                                .frame(width: 96, height: 96)
                                .shadow(color: Color.apexLava.opacity(glow ? 0.7 : 0.3), radius: glow ? 26 : 12)
                            Image(systemName: "map.fill").font(.system(size: 44, weight: .bold)).foregroundColor(.white)
                        }
                        Text("GEOG APEX")
                            .font(.system(size: 30, weight: .heavy, design: .rounded)).tracking(2)
                            .foregroundStyle(LinearGradient(colors: [.apexGold, .apexLava], startPoint: .leading, endPoint: .trailing))
                        Text("地 理 登 顶 · 图 表 秒 杀")
                            .font(.system(size: 14, weight: .medium)).tracking(2).foregroundColor(.white.opacity(0.6))
                    }
                    .padding(.top, 48)

                    // 超能力 Hero
                    VStack(spacing: 10) {
                        Text("装上 GeogApex，解锁「读图秒杀」超能力")
                            .font(.system(size: 18, weight: .bold)).multilineTextAlignment(.center).foregroundColor(.white)
                        Text("从初中的经纬定位，到高考的区域综合题\n看穿材料背后的得分点，一套武器就能稳")
                            .font(.system(size: 13)).multilineTextAlignment(.center).foregroundColor(.white.opacity(0.6)).lineSpacing(4)
                    }
                    .padding(.top, 28).padding(.horizontal, 24)

                    // 卖点卡片
                    VStack(spacing: 12) {
                        ForEach(Array(features.enumerated()), id: \.offset) { _, f in
                            HStack(spacing: 14) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 12).fill(f.color.opacity(0.20)).frame(width: 46, height: 46)
                                    Image(systemName: f.icon).font(.system(size: 20, weight: .semibold)).foregroundColor(f.color)
                                }
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(f.title).font(.system(size: 16, weight: .bold)).foregroundColor(.white)
                                    Text(f.desc).font(.system(size: 13)).foregroundColor(.white.opacity(0.65)).lineSpacing(2).fixedSize(horizontal: false, vertical: true)
                                }
                                Spacer(minLength: 0)
                            }
                            .padding(14)
                            .background(RoundedRectangle(cornerRadius: 16).fill(Color.white.opacity(0.06)))
                        }
                    }
                    .padding(.top, 28).padding(.horizontal, 24)

                    // 数据统计
                    HStack(spacing: 0) {
                        stat("\(MainLineData.nodes.count)", "登顶关卡")
                        statDivider
                        stat("\(BossDuelData.all.count)", "Boss 战例")
                        statDivider
                        stat("\(WeaponGuideData.all.count)", "秒杀武器")
                    }
                    .padding(.vertical, 18).padding(.horizontal, 24)
                    .background(RoundedRectangle(cornerRadius: 16).fill(Color.white.opacity(0.05)))
                    .padding(.top, 24).padding(.horizontal, 24)

                    // 开发者区
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 12) {
                            ZStack {
                                Circle().fill(LinearGradient(colors: [.apexGold, .apexLava], startPoint: .top, endPoint: .bottom)).frame(width: 44, height: 44)
                                Text("K").font(.system(size: 22, weight: .heavy)).foregroundColor(.white)
                            }
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Top King").font(.system(size: 16, weight: .bold)).foregroundColor(.white)
                                Text("独立开发者 / 教育科技探索者").font(.system(size: 12)).foregroundColor(.white.opacity(0.6))
                            }
                            Spacer()
                        }
                        Text("专注教育类 App，用科技让学习更高效。GeogApex 把地理人的「读图之眼」带进高考——定位、成因、区位、治理，让每道综合题都有一套可迁移的答案，也让地理重新变得好玩。")
                            .font(.system(size: 13)).foregroundColor(.white.opacity(0.65)).lineSpacing(3)
                    }
                    .padding(16)
                    .background(RoundedRectangle(cornerRadius: 16).fill(Color.white.opacity(0.06)))
                    .padding(.top, 24).padding(.horizontal, 24)

                    // 版权
                    VStack(spacing: 4) {
                        Text("GeogApex · 地理登顶  v1.0.0").font(.system(size: 12)).foregroundColor(.white.opacity(0.5))
                        Text("© 2026 Top King. All rights reserved.").font(.system(size: 11)).foregroundColor(.white.opacity(0.35))
                    }
                    .padding(.top, 22).padding(.bottom, 120)
                }
                .frame(maxWidth: 600).frame(maxWidth: .infinity)
                .opacity(appeared ? 1 : 0).offset(y: appeared ? 0 : 24)
            }

            // 底部固定进入按钮
            VStack {
                Spacer()
                Button(action: onEnter) {
                    HStack(spacing: 8) {
                        Text("开 启 地 理 登 顶 之 旅").fontWeight(.bold).tracking(1)
                        Image(systemName: "arrow.right")
                    }
                    .font(.system(size: 17, weight: .bold)).foregroundColor(.white)
                    .frame(maxWidth: .infinity).padding(.vertical, 16)
                    .background(LinearGradient(colors: [.apexLava, .apexGold], startPoint: .leading, endPoint: .trailing),
                                in: RoundedRectangle(cornerRadius: 16))
                    .shadow(color: Color.apexLava.opacity(0.45), radius: 14, y: 4)
                }
                .frame(maxWidth: 600 - 48).padding(.horizontal, 24).padding(.bottom, 20)
                .background(
                    LinearGradient(colors: [Color(UIColor(hex6: 0x0A1420)).opacity(0), Color(UIColor(hex6: 0x0A1420))], startPoint: .top, endPoint: .bottom)
                        .frame(height: 120).allowsHitTesting(false), alignment: .bottom
                )
            }
            .ignoresSafeArea(edges: .bottom)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.7)) { appeared = true }
            withAnimation(.easeInOut(duration: 1.6).repeatForever(autoreverses: true)) { glow = true }
        }
    }

    private func stat(_ n: String, _ label: String) -> some View {
        VStack(spacing: 4) {
            Text(n).font(.system(size: 24, weight: .heavy, design: .rounded)).foregroundColor(.apexGold)
            Text(label).font(.system(size: 12)).foregroundColor(.white.opacity(0.6))
        }
        .frame(maxWidth: .infinity)
    }

    private var statDivider: some View {
        Rectangle().fill(Color.white.opacity(0.2)).frame(width: 1, height: 30)
    }
}
