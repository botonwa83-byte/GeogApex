import SwiftUI

struct TrainingView: View {
    @ObservedObject private var purchase = PurchaseManager.shared
    @State private var showPaywall = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                    learningLoop
                    examPracticeSection
                    premiumValueCard
                    trainingEntrances
                    coverageDashboard
                }
                .padding(Spacing.lg)
                .padding(.bottom, Spacing.xxl)
                .readableWidth()
            }
            .background(Color.apexBackground.ignoresSafeArea())
            .navigationTitle("答案工厂")
            .sheet(isPresented: $showPaywall) { PaywallView() }
        }
    }

    private var coverageDashboard: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "考点全覆盖", systemImage: "checklist.checked", accent: .apexTeal)
            HStack(spacing: Spacing.md) {
                stat("\(MainLineData.allKnowledgePoints.count)", "考点", .apexTeal)
                stat("\(QuestionBank.all.count)", "选择题", .apexBlue)
                stat("\(SubjectiveQuestionData.all.count)", "非选择题", .apexRed)
            }
            HStack(spacing: Spacing.sm) {
                ForEach(ImportanceGrade.allCases.reversed()) { grade in
                    let count = MainLineData.allKnowledgePoints.filter { $0.grade == grade }.count
                    TagChip(text: "\(grade.rawValue) \(count)", color: .grade(grade))
                }
            }
        }
        .cardSurface()
    }

    private var trainingEntrances: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "专项训练", systemImage: "square.grid.2x2", accent: .apexBlue)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 165), spacing: Spacing.md)], spacing: Spacing.md) {
                NavigationLink { MaterialCaseListView() } label: {
                    entranceCard(icon: "scissors", color: .apexGold, title: "材料切片机", subtitle: "\(MaterialCaseData.all.count) 个材料案例")
                }
                .buttonStyle(.plain)

                NavigationLink { DuelListView() } label: {
                    entranceCard(icon: "bolt.shield", color: .apexRed, title: "Boss 双解", subtitle: "\(BossDuelData.all.count) 个压轴对决")
                }
                .buttonStyle(.plain)

                NavigationLink { SubjectivePracticeListView() } label: {
                    entranceCard(icon: "text.append", color: .apexTeal, title: "主观题训练", subtitle: "\(SubjectiveQuestionData.all.count) 道非选择题")
                }
                .buttonStyle(.plain)

                NavigationLink { MemoryTypeListView() } label: {
                    entranceCard(icon: "brain.head.profile", color: .apexViolet, title: "记忆引擎", subtitle: "\(MemoryData.all.count) 张考点卡")
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func entranceCard(icon: String, color: Color, title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
                .frame(width: 40, height: 40)
                .background(color.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
            Text(title)
                .font(AppFont.cardTitle)
                .foregroundColor(.primary)
                .lineLimit(1)
            Text(subtitle)
                .font(.caption)
                .foregroundColor(.secondary)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface(padding: Spacing.md)
    }

    private var examPracticeSection: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "高考比例套练", systemImage: "doc.text.magnifyingglass", accent: .apexLava)
            HStack(spacing: Spacing.md) {
                stat("\(ExamPracticeBlueprint.choiceScore)", "选择题分", .apexBlue)
                stat("\(ExamPracticeBlueprint.subjectiveScore)", "非选择分", .apexRed)
                stat("\(ExamPracticeBlueprint.choiceQuestionCount)+\(ExamPracticeBlueprint.subjectiveQuestionCount)", "题型结构", .apexGold)
            }
            Text(ExamPracticeBlueprint.sourceNote)
                .font(.caption)
                .foregroundColor(.secondary)
            ForEach(Array(ExamPracticeData.all.enumerated()), id: \.element.id) { index, set in
                if purchase.isExamPracticePremiumLocked(index: index) {
                    Button { showPaywall = true } label: {
                        ExamPracticeRow(set: set, locked: true)
                    }
                    .buttonStyle(.plain)
                } else {
                    NavigationLink { ExamPracticeSetView(set: set) } label: {
                        ExamPracticeRow(set: set, locked: false)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func stat(_ value: String, _ label: String, _ color: Color) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(AppFont.stat(24))
                .foregroundColor(color)
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }

    private var learningLoop: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "提分闭环", systemImage: "arrow.triangle.2.circlepath", accent: .apexLava)
            HStack(spacing: Spacing.sm) {
                loopStep("学", "主线考点", .apexLava)
                loopStep("练", "套卷训练", .apexBlue)
                loopStep("写", "主观表达", .apexGold)
                loopStep("复", "错题复习", .apexTeal)
            }
            Text("这里集中放题库和训练；规律、难点、图表排雷等方法工具在“地理工具”里。")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .cardSurface()
    }

    private func loopStep(_ mark: String, _ title: String, _ color: Color) -> some View {
        VStack(spacing: 4) {
            Text(mark)
                .font(AppFont.cardTitle)
                .foregroundColor(.white)
                .frame(width: 30, height: 30)
                .background(color)
                .clipShape(Circle())
            Text(title)
                .font(.caption2)
                .foregroundColor(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity)
    }

    @ViewBuilder
    private var premiumValueCard: some View {
        if !purchase.isUnlocked {
            Button { showPaywall = true } label: {
                VStack(alignment: .leading, spacing: Spacing.md) {
                    HStack(spacing: Spacing.md) {
                        Image(systemName: "crown.fill")
                            .font(.title3)
                            .foregroundColor(.apexGold)
                            .frame(width: 42, height: 42)
                            .background(Color.apexGold.opacity(0.12))
                            .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
                        VStack(alignment: .leading, spacing: 3) {
                            Text(PremiumContentPlan.title)
                                .font(AppFont.cardTitle)
                                .foregroundColor(.primary)
                            Text(PremiumContentPlan.unlockSummary)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .lineLimit(2)
                        }
                        Spacer(minLength: 0)
                        TagChip(text: purchase.product?.displayPrice ?? "¥22", color: .apexGold)
                    }
                    HStack(spacing: Spacing.sm) {
                        ForEach(PremiumContentPlan.pillars.prefix(3)) { pillar in
                            TagChip(text: pillar.metric, color: .apexLava)
                        }
                    }
                }
                .cardSurface()
            }
            .buttonStyle(.plain)
        }
    }

}

struct MaterialCaseListView: View {
    @ObservedObject private var purchase = PurchaseManager.shared
    @State private var showPaywall = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.md) {
                materialCases
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("材料切片机")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showPaywall) { PaywallView() }
    }

    private var materialCases: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "材料切片机", systemImage: "scissors", accent: .apexGold)
            ForEach(Array(MaterialCaseData.all.enumerated()), id: \.element.id) { index, item in
                if purchase.isMaterialCasePremiumLocked(index: index) {
                    Button { showPaywall = true } label: {
                        MaterialCaseRow(item: item, locked: true)
                    }
                    .buttonStyle(.plain)
                } else {
                    NavigationLink { MaterialCaseDetailView(item: item) } label: {
                        MaterialCaseRow(item: item, locked: false)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

struct SubjectivePracticeListView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.md) {
                subjectivePractice
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("主观题训练")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var subjectivePractice: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "S/A 非选择题训练", systemImage: "text.append", accent: .apexRed)
            ForEach(SubjectiveQuestionData.all) { item in
                NavigationLink { SubjectiveQuestionDetailView(item: item) } label: {
                    HStack(spacing: Spacing.md) {
                        Image(systemName: "pencil.and.list.clipboard")
                            .font(.title3)
                            .frame(width: 42, height: 42)
                            .background(Color.grade(item.grade).opacity(0.12))
                            .foregroundColor(.grade(item.grade))
                            .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
                        VStack(alignment: .leading, spacing: 3) {
                            Text(item.prompt)
                                .font(AppFont.cardTitle)
                                .foregroundColor(.primary)
                                .lineLimit(2)
                            HStack {
                                TagChip(text: "\(item.grade.rawValue)级", color: .grade(item.grade))
                                TagChip(text: item.questionType.shortName, color: .apexTeal)
                                TagChip(text: "\(item.score)分", color: .apexRed)
                            }
                        }
                        Spacer(minLength: 0)
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .cardSurface()
                }
                .buttonStyle(.plain)
            }
        }
    }
}

struct MemoryTypeListView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.md) {
                memoryCards
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("记忆引擎")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var memoryCards: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "高权重记忆引擎", systemImage: "brain.head.profile", accent: .apexViolet)
            ForEach(MemoryCardType.allCases) { type in
                NavigationLink { MemoryCardListView(type: type) } label: {
                    let count = MemoryData.cards(type: type).count
                    HStack {
                        Text(type.rawValue)
                            .font(AppFont.cardTitle)
                            .foregroundColor(.primary)
                        Spacer()
                        Text("\(count) 张")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .cardSurface(padding: Spacing.md)
                }
                .buttonStyle(.plain)
            }
        }
    }
}

private struct ExamPracticeRow: View {
    let set: ExamPracticeSet
    let locked: Bool

    var body: some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: locked ? "crown.fill" : "timer")
                .font(.title3)
                .frame(width: 42, height: 42)
                .background((locked ? Color.apexGold : Color.apexLava).opacity(0.12))
                .foregroundColor(locked ? .apexGold : .apexLava)
                .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
            VStack(alignment: .leading, spacing: 3) {
                Text(set.title)
                    .font(AppFont.cardTitle)
                    .foregroundColor(.primary)
                Text("按分值配比：选择题 \(set.choiceScore) 分 + 非选择题 \(set.subjectiveScore) 分")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer(minLength: 0)
            if locked {
                TagChip(text: "完整版", color: .apexGold)
            } else {
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .cardSurface()
    }
}

private struct MaterialCaseRow: View {
    let item: MaterialCase
    let locked: Bool

    var body: some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: locked ? "crown.fill" : "doc.text.magnifyingglass")
                .font(.title3)
                .frame(width: 42, height: 42)
                .background((locked ? Color.apexGold : Color.apexTeal).opacity(0.12))
                .foregroundColor(locked ? .apexGold : .apexTeal)
                .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
            VStack(alignment: .leading, spacing: 3) {
                Text(item.title)
                    .font(AppFont.cardTitle)
                    .foregroundColor(.primary)
                Text("\(item.subject) · \(item.goal)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
            Spacer(minLength: 0)
            if locked {
                TagChip(text: "完整版", color: .apexGold)
            } else {
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .cardSurface()
    }
}

private struct BossDuelTrainingRow: View {
    let duel: BossDuel
    let locked: Bool

    var body: some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: locked ? "crown.fill" : duel.weapon.icon)
                .font(.title3)
                .frame(width: 42, height: 42)
                .background((locked ? Color.apexGold : Color.apexRed).opacity(0.12))
                .foregroundColor(locked ? .apexGold : .apexRed)
                .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
            VStack(alignment: .leading, spacing: 3) {
                Text(duel.title)
                    .font(AppFont.cardTitle)
                    .foregroundColor(.primary)
                Text(duel.keyInsight)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                HStack(spacing: Spacing.sm) {
                    TagChip(text: duel.weapon.name, color: .apexRed)
                    TagChip(text: "\(PracticeLinker.choiceQuestions(for: duel).count) 题", color: .apexBlue)
                }
            }
            Spacer(minLength: 0)
            if locked {
                TagChip(text: "完整版", color: .apexGold)
            } else {
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .cardSurface()
    }
}

struct MaterialCaseDetailView: View {
    let item: MaterialCase
    private var choiceQuestions: [GeographyQuestion] { PracticeLinker.choiceQuestions(for: item) }
    private var subjectiveQuestions: [SubjectiveQuestion] { PracticeLinker.subjectiveQuestions(for: item) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text(item.title)
                        .font(.title2.weight(.bold))
                    Text(item.material)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Text(item.question)
                        .font(AppFont.cardTitle)
                }
                .cardSurface()

                slicerGrid
                answerBlock
                linkedPracticeBlock
                diagnosticsBlock
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("材料切片")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var slicerGrid: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "五刀切开", systemImage: "scissors", accent: .apexGold)
            slice("主体", item.subject, .apexRed)
            slice("行为", item.action, .apexTeal)
            slice("对象", item.object, .apexBlue)
            slice("目标", item.goal, .apexGold)
            slice("召回考点", item.knowledgeIds.compactMap { MainLineData.knowledge(id: $0)?.title }.joined(separator: "、"), .apexViolet)
        }
        .cardSurface()
    }

    private func slice(_ title: String, _ value: String, _ color: Color) -> some View {
        HStack(alignment: .top, spacing: Spacing.md) {
            TagChip(text: title, color: color)
            Text(value)
                .font(.subheadline)
            Spacer(minLength: 0)
        }
    }

    private var answerBlock: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            SectionHeader(title: "明确答案句", systemImage: "text.quote", accent: .apexTeal)
            ForEach(Array(item.answerSentences.enumerated()), id: \.offset) { index, sentence in
                Text("\(index + 1). \(sentence)")
                    .font(.subheadline)
            }
            Divider()
            Text("为什么这样答：先把材料切成主体、行为、对象和目标，再把每个切片改写成一句采分句；这样答案既贴材料，又有地理术语和因果方向。")
                .font(.caption)
                .foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .cardSurface()
    }

    private var linkedPracticeBlock: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            SectionHeader(title: "关联练习", systemImage: "pencil.and.list.clipboard", accent: .apexBlue)
            ForEach(subjectiveQuestions.prefix(4)) { question in
                NavigationLink { SubjectiveQuestionDetailView(item: question) } label: {
                    practiceLine(question.prompt, subtitle: "主观题", color: .apexRed)
                }
                .buttonStyle(.plain)
            }
            ForEach(choiceQuestions.prefix(4)) { question in
                NavigationLink { QuestionDetailView(question: question) } label: {
                    practiceLine(question.prompt, subtitle: "选择题", color: .apexBlue)
                }
                .buttonStyle(.plain)
            }
        }
        .cardSurface()
    }

    private func practiceLine(_ title: String, subtitle: String, color: Color) -> some View {
        HStack(spacing: Spacing.md) {
            TagChip(text: subtitle, color: color)
            Text(title)
                .font(.subheadline)
                .foregroundColor(.primary)
                .lineLimit(2)
            Spacer(minLength: 0)
        }
        .padding(.vertical, 3)
    }

    private var diagnosticsBlock: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            SectionHeader(title: "扣分提醒", systemImage: "exclamationmark.triangle", accent: .apexDanger)
            ForEach(item.diagnostics, id: \.self) { text in
                Label(text, systemImage: "checkmark.circle")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .cardSurface()
    }
}

struct SubjectiveQuestionDetailView: View {
    let item: SubjectiveQuestion

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    TagChip(text: "\(item.grade.rawValue)级", color: .grade(item.grade))
                    TagChip(text: item.questionType.rawValue, color: .apexTeal)
                    TagChip(text: "\(item.score)分", color: .apexRed)
                    Text(item.material)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Text(item.prompt)
                        .font(.title3.weight(.bold))
                }
                .cardSurface()

                if let diagram = item.diagram {
                    GeoDiagramView(diagram: diagram)
                }

                VStack(alignment: .leading, spacing: Spacing.sm) {
                    SectionHeader(title: "参考答案与采分点", systemImage: "list.bullet.clipboard", accent: .apexRed)
                    ForEach(Array(item.answerPoints.enumerated()), id: \.offset) { index, point in
                        HStack(alignment: .top, spacing: Spacing.sm) {
                            Text("\(index + 1)")
                                .font(AppFont.chip)
                                .foregroundColor(.white)
                                .frame(width: 22, height: 22)
                                .background(index == 0 ? Color.apexRed : Color.apexTeal)
                                .clipShape(Circle())
                            VStack(alignment: .leading, spacing: 3) {
                                Text(point)
                                    .font(.subheadline)
                                    .foregroundColor(.primary)
                                    .fixedSize(horizontal: false, vertical: true)
                                if index == 0 {
                                    Text("先定题型和材料落点，后面的答案才不会散。")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                        .padding(.vertical, 3)
                    }
                }
                .cardSurface()

                VStack(alignment: .leading, spacing: Spacing.sm) {
                    SectionHeader(title: "为什么这样答", systemImage: "lightbulb", accent: .apexGold)
                    Text(answerReason)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .cardSurface()

                VStack(alignment: .leading, spacing: Spacing.sm) {
                    SectionHeader(title: "自查清单", systemImage: "checkmark.seal", accent: .apexTeal)
                    ForEach(item.diagnostics, id: \.self) { text in
                        Label(text, systemImage: "square")
                            .font(.subheadline)
                    }
                }
                .cardSurface()
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("主观题训练")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var answerReason: String {
        let point = MainLineData.knowledge(id: item.knowledgeId)?.title ?? "本题考点"
        return "这道题不是让学生背模板，而是考“材料信息 -> \(point) -> 地理因果链”的转换。答案先扣住设问类型，再引用材料中的区域、图表或关键词，最后写出影响、限制或措施，所以每条采分点都能对应阅卷得分。"
    }
}

struct ExamPracticeSetView: View {
    let set: ExamPracticeSet

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text(set.title)
                        .font(.title2.weight(.bold))
                    Text(ExamPracticeBlueprint.sourceNote)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    HStack(spacing: Spacing.md) {
                        scoreBlock("\(set.choiceScore)", "选择题分", .apexBlue)
                        scoreBlock("\(set.subjectiveScore)", "非选择分", .apexRed)
                    }
                }
                .cardSurface()

                VStack(alignment: .leading, spacing: Spacing.md) {
                    SectionHeader(title: "一、单项选择题（48分）", systemImage: "checkmark.seal", accent: .apexBlue)
                    ForEach(Array(set.choiceQuestions.enumerated()), id: \.element.id) { index, question in
                        NavigationLink { QuestionDetailView(question: question) } label: {
                            practiceRow("\(index + 1). \(question.prompt)",
                                        subtitle: MainLineData.knowledge(id: question.knowledgeId)?.title,
                                        color: .apexBlue)
                        }
                        .buttonStyle(.plain)
                    }
                }

                VStack(alignment: .leading, spacing: Spacing.md) {
                    SectionHeader(title: "二、非选择题（52分）", systemImage: "text.append", accent: .apexRed)
                    ForEach(Array(set.subjectiveQuestions.enumerated()), id: \.element.id) { index, question in
                        NavigationLink { SubjectiveQuestionDetailView(item: question) } label: {
                            practiceRow("\(index + 17). \(question.prompt)",
                                        subtitle: "\(question.questionType.rawValue) · \(question.score)分 · \(MainLineData.knowledge(id: question.knowledgeId)?.title ?? "")",
                                        color: .apexRed)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("高考比例套练")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func scoreBlock(_ value: String, _ title: String, _ color: Color) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(AppFont.stat(24))
                .foregroundColor(color)
            Text(title)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }

    private func practiceRow(_ title: String, subtitle: String?, color: Color) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: "arrow.right.circle")
                .foregroundColor(color)
                .frame(width: 24)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.primary)
                    .lineLimit(2)
                if let subtitle {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            Spacer(minLength: 0)
        }
        .cardSurface(padding: Spacing.md)
    }
}

struct MemoryCardListView: View {
    let type: MemoryCardType

    private var cards: [MemoryCard] { MemoryData.cards(type: type) }

    var body: some View {
        List(cards) { card in
            VStack(alignment: .leading, spacing: Spacing.sm) {
                HStack {
                    Text(card.front)
                        .font(AppFont.cardTitle)
                    Spacer()
                    TagChip(text: "\(card.grade.rawValue)级", color: .grade(card.grade))
                }
                Text(card.back)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(.vertical, 4)
        }
        .navigationTitle(type.rawValue)
    }
}

struct ToolPracticeBlock: View {
    let title: String
    let accent: Color
    let choiceQuestions: [GeographyQuestion]
    let subjectiveQuestions: [SubjectiveQuestion]

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            HStack {
                SectionHeader(title: title, systemImage: "pencil.and.list.clipboard", accent: accent)
                Text("\(choiceQuestions.count + subjectiveQuestions.count)题")
                    .font(AppFont.chip)
                    .foregroundColor(.secondary)
            }

            ForEach(subjectiveQuestions.prefix(2)) { question in
                NavigationLink { SubjectiveQuestionDetailView(item: question) } label: {
                    practiceRow(kind: "主观题",
                                title: question.prompt,
                                subtitle: "\(question.score)分 · \(question.questionType.shortName) · 阅卷采分点",
                                color: .apexRed)
                }
                .buttonStyle(.plain)
            }

            ForEach(choiceQuestions.prefix(3)) { question in
                NavigationLink { QuestionDetailView(question: question) } label: {
                    practiceRow(kind: "选择题",
                                title: question.prompt,
                                subtitle: question.trapTags.isEmpty ? "高分解析 · 秒判口令" : question.trapTags.joined(separator: " / "),
                                color: .apexBlue)
                }
                .buttonStyle(.plain)
            }
        }
        .cardSurface()
    }

    private func practiceRow(kind: String, title: String, subtitle: String, color: Color) -> some View {
        HStack(alignment: .top, spacing: Spacing.md) {
            TagChip(text: kind, color: color)
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.primary)
                    .lineLimit(2)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
                .padding(.top, 3)
        }
        .padding(.vertical, 4)
    }
}
