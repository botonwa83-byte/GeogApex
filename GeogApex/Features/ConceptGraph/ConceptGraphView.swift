import SwiftUI

struct ConceptGraphView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                    graphSummary
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: Spacing.md)], spacing: Spacing.md) {
                        ForEach(ConceptGraphData.nodes) { node in
                            NavigationLink {
                                ConceptDetailView(node: node)
                            } label: {
                                ConceptTile(node: node)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(Spacing.lg)
                .padding(.bottom, Spacing.xxl)
                .readableWidth()
            }
            .background(Color.apexBackground.ignoresSafeArea())
            .navigationTitle("概念星图")
        }
    }

    private var graphSummary: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "高考地理知识网络", systemImage: "network", accent: .apexTeal)
            Text("节点按空间定位、地理过程、区位因素和材料触发词组织。先定区域，再拆要素，最后把图表信息写进因果链。")
                .font(.subheadline)
                .foregroundColor(.secondary)
            HStack {
                stat("\(ConceptGraphData.nodes.count)", "核心节点", .apexTeal)
                stat("\(ConceptGraphData.edges.count)", "关系边", .apexBlue)
                stat("\(ConceptGraphData.nodes.filter { $0.grade == .s }.count)", "S级", .apexRed)
            }
        }
        .cardSurface()
    }

    private func stat(_ value: String, _ label: String, _ color: Color) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(AppFont.stat(22))
                .foregroundColor(color)
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

private struct ConceptTile: View {
    let node: ConceptNode

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack {
                TagChip(text: node.grade.rawValue, color: .grade(node.grade))
                Spacer()
                Image(systemName: node.topic.icon)
                    .foregroundColor(node.topic.stage.color)
            }
            Text(node.title)
                .font(AppFont.cardTitle)
                .foregroundColor(.primary)
                .lineLimit(1)
            Text(node.subtitle)
                .font(.caption)
                .foregroundColor(.secondary)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(padding: Spacing.md)
    }
}

private struct ConceptDetailView: View {
    let node: ConceptNode

    private var edges: [ConceptEdge] { ConceptGraphData.related(to: node.id) }
    private var choiceQuestions: [GeographyQuestion] { PracticeLinker.choiceQuestions(for: node) }
    private var subjectiveQuestions: [SubjectiveQuestion] { PracticeLinker.subjectiveQuestions(for: node) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                detailHero(title: node.title,
                           subtitle: node.subtitle,
                           icon: node.topic.icon,
                           color: node.topic.stage.color)
                tagBlock("材料触发词", icon: "tag", color: .apexGold, tags: node.triggerWords)

                if !edges.isEmpty {
                    VStack(alignment: .leading, spacing: Spacing.sm) {
                        SectionHeader(title: "关系边", systemImage: "arrow.left.and.right", accent: .apexTeal)
                        ForEach(edges) { edge in
                            let otherId = edge.from == node.id ? edge.to : edge.from
                            let other = ConceptGraphData.concept(id: otherId)?.title ?? otherId
                            HStack(alignment: .top, spacing: Spacing.sm) {
                                Image(systemName: "arrow.left.and.right")
                                    .foregroundColor(.apexTeal)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(other)
                                        .font(.subheadline.weight(.semibold))
                                    Text(edge.relation)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                    .cardSurface()
                }

                ToolPracticeBlock(title: "概念迁移练习",
                                  accent: node.topic.stage.color,
                                  choiceQuestions: choiceQuestions,
                                  subjectiveQuestions: subjectiveQuestions)
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle(node.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
