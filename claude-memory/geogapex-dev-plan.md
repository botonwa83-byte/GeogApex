# GeogApex Development Memory

> Replaces a previous `polapex-dev-plan.md` that was a leftover copy from the sibling
> PolApex (Politics/政治) project — it described 112 political knowledge points,
> 矛盾观/文化创新 etc., which never applied to GeogApex and was inconsistent with the
> actual code. Removed 2026-06-22; this file reflects GeogApex's real state going forward.

## Objective

GeogApex (地理登顶) is the Gaokao-geography member of the Apex family.

- Bundle id: `com.geogapex.app`
- IAP product id: `com.geogapex.app.full_unlock` (one-time unlock, ¥22 reference price)
- Tech stack: SwiftUI / iOS 16+ / Swift 5 / XcodeGen (`project.yml` globs the `GeogApex/` source folder, so new files are picked up automatically after `xcodegen generate`)
- Product core: weighted knowledge coverage + spaced review + material-to-answer training loop, mirroring the PolApex/HistApex Apex-family shell (DesignSystem, ThemeColors, ReviewScheduler shape, paywall structure) but with a self-built geography content core.

## State as of 2026-06-22 pre-launch audit

- 18 `LearningNode`s / 36 `KnowledgePoint`s (25 S-grade, 11 A-grade) across junior spatial basics, 必修 (required), 选择性必修 (elective), and sprint stages.
- 65 hand-authored MCQs + 10 hand-authored subjective questions, plus a procedurally generated fallback pool (`QuestionBank.generated` / `SubjectiveQuestionData.generated`) that fills gaps with template/meta-cognitive questions rather than real geography content.
- Only 5 knowledge points (k0101/k0201/k0401/k0501/k0601) had genuinely hand-authored deep explanations; the other 31 silently used a generic auto-filled fallback while `PremiumContentPlan` reported all 36 as "深讲" — this was a content-honesty bug.
- `ExamPracticeBlueprint`'s assembled 16+4 exam sets excluded `resourceSecurity` (资源环境安全/双碳/能源安全) entirely from both choice and subjective slots.
- 8 `BossDuel` cases shared identical placeholder `material`/`question` text — only titles and method steps were case-specific.
- No visual diagram/map assets anywhere in the project (`Resources/Assets.xcassets` has only the app icon); all chart/map references in questions are text-only descriptions.
- No privacy policy, terms of service, or `PrivacyInfo.xcprivacy`.
- Full audit findings and the approved remediation plan live in the Claude Code plan history (see conversation dated 2026-06-22); this file tracks execution progress against that plan.

## Phase Plan (post-audit remediation)

### Phase 1 — Foundational fixes (no new curriculum content)
- [x] Fixed 7 hand-authored subjective questions whose `answerPoints` had fewer than 4 entries (was failing `testAuthoredPracticeReferencesResolve`/`testSubjectiveAnswersLookLikeScoringRubrics` before any of this work started — a pre-existing regression, not something introduced by this pass).
- [x] Softened a fabricated-sounding statistic ("住宅用地一般占城市土地面积的40%-60%", exceeds the commonly cited GB50137-2011 range) to a non-numeric, textbook-safe claim.
- [x] Added `KnowledgeExplanation.isHandAuthored` so `hasDeepExplanation`/`PremiumContentPlan`'s "深讲" metric reflects genuinely authored depth (now 5) instead of always-true.
- [x] Added `resourceSecurity` to `ExamPracticeBlueprint.choiceTopicSlots` (2 slots, borrowed from atmosphere/hydrologyLandform 3→2 each) and swapped it in for `hydrologyLandform` in `subjectiveTopicSlots`/`subjectiveQuestionSlots`; added one new authored resourceSecurity subjective question (`asq_res_01`) so the slot isn't backed by generated filler; updated `GeogApexTests` accordingly.
- [x] Replaced this stale memory file.

### Phase 2 — Architecture groundwork (pure refactor + new renderer, no content change)
- [ ] Split `GeogContentData.swift` / `AuthoredPracticeData.swift` / `ExpansionData.swift` into per-module extension files (see plan for exact file list); call sites (`MainLineData.nodes`, `QuestionBank.all`, etc.) keep their names.
- [ ] Add `Core/Renderer/GeoDiagram.swift` + `GeoDiagramView.swift` (declarative Canvas-based diagram model: isoline contour, climate chart, thermal circulation, river cross-section, wind rose), with optional `diagram` fields on `GeographyQuestion`/`SubjectiveQuestion`/`MaterialCase`.
- [ ] Backfill real deep explanations for the remaining 31 knowledge points (tracked separately so the "深讲" metric keeps climbing honestly as work lands, not just as a side effect of new-node batches).

### Phase 3 — Curriculum-aligned content expansion (batches, ~100-130 points / 45-55 nodes target)
Batch order: ① 必修1 补缺(自然灾害/海水运动) → ② 必修2 深化(城镇化/交通运输布局) → ③ 选择性必修1 深化 → ④ 选择性必修2(西气东输/南水北调/长江经济带/京津冀/粤港澳大湾区) → ⑤ 选择性必修3 深化(资源安全/环境安全/海洋权益) → ⑥ 中国分区地理案例 → ⑦ 世界分区地理案例 → ⑧ 冲刺深化 + 补全 BossDuel 真实材料。

Each batch is a vertical slice (node+points / ≥3 authored MCQ per S point, ≥2 per A / ≥1 authored essay / real material where applicable) and must leave `xcodebuild test` green before the next batch starts.

**Node-ordering convention (adopted in batch ①, keep for all future batches):** `sprintNodes` must always render last (`MainLineData.nodes.last?.stage == .sprint`, asserted by `testMainLineHasGeographyCoverage`). New modules are appended to the `MainLineData.nodes` concatenation **immediately before** `sprintNodes`, never inserted mid-sequence among already-shipped modules — that would force renumbering every node after the insertion point. Concretely: give new nodes the next unused `order` values (continuing from the current max non-sprint order), then bump the two sprint nodes' `order` by however many new nodes were added. New knowledge-point IDs use a per-batch reserved prefix (`k20xx` used by batch ①; pick the next free `k3xxx`/`k4xxx`/etc. band per future batch and note it in that batch's node file header) to avoid collisions with `k01xx`-`k18xx`.

- [x] **Batch ① (2026-06-22):** Added `naturalDisaster` (气象灾害与防御 n19, 地质灾害与防灾减灾 n20) and `oceanMovement` (海水运动与渔场航线 n21) topics/nodes, 6 new knowledge points (k2001-k2006) all with hand-authored deep explanations (not the generic fallback), 17 new authored MCQs, 6 new authored subjective questions, 2 new weapons (`disasterChainAnalysis`, `oceanCurrentModel`) with guide copy, and wired both into `PracticeLinker`'s weapon fallback map. `MainLineData.nodes` grew 18→21; sprint nodes renumbered 17/18→20/21 per the ordering convention above. `xcodebuild build`+`test` green (12/12) after this batch.
- [x] **Batch ② (2026-06-22):** Deepened `populationUrban` (城镇化进程与特征 n22, 城市群与都市圈 n23) and `industryTransport` (交通运输方式比较 n24, 交通布局与区域发展 n25). 8 new knowledge points (k2101-k2108, `k21xx` band reserved for this batch), all with hand-authored deep explanations. 20 new authored MCQs, 8 new authored subjective questions. `MainLineData.nodes` grew 21→25; sprint renumbered 20/21→24/25. `xcodebuild build`+`test` green (12/12) after this batch. Note: hit the same "answerPoints count < 4" pitfall twice in this batch (test requires ≥4 raw answer points before the `enhanced()` high-score-sentence append) — when authoring new subjective questions, default to splitting into 4 granular scoring points up front rather than 2-3 broad ones.
- [x] **Batch ③ (2026-06-22):** Deepened 选择性必修1 across `earthMovement`(太阳光照图与特殊日期 n26), `hydrologyLandform`(板块运动与地质构造 n27), `atmosphere`(三圈环流与季风环流 n28), `oceanMovement`(潮汐与海气相互作用 n29), `naturalEnvironment`(整体性差异性深化 n30). 10 new knowledge points (k2201-k2210, `k22xx` band), all hand-authored deep explanations. 26 new authored MCQs, 10 new authored subjective questions. `MainLineData.nodes` grew 25→30; sprint renumbered 24/25→29/30. Hit the answerPoints<4 pitfall again (4 instances this batch) — **lesson reinforced**: always count raw answerPoints array elements before committing a subjective question; default to 4 granular points, never write 2-3 "big" points expecting `enhanced()` to pad them.
- [x] **Batch ④ (2026-06-22):** Added 选择性必修2 区际联系与国家战略案例 under `regionalDevelopment`: 资源跨区域调配(西气东输/南水北调 n31), 国家区域协调发展战略(长江经济带/京津冀协同 n32), 粤港澳大湾区与区域协作(n33). 6 new knowledge points (k2301-k2306, `k23xx` band). 15 new authored MCQs, 6 new authored subjective questions. `MainLineData.nodes` grew 30→33; sprint renumbered 29/30→32/33. **Confidence flag:** k2304 (京津冀协同发展) deliberately avoids quoting precise official three-city functional-positioning slogans from memory (e.g. exact "四个中心" wording) since policy documents get updated and exact phrasing risk is real — content states the durable core logic (疏解非首都功能/差异化分工/雄安承接) instead. Recommend the user spot-check this one node's wording against the latest official京津冀协同发展文件 if 100% precision matters for this app's use case. All other batch ④ facts (西气东输/南水北调线路、粤港澳大湾区三地定位、长江经济带"生态优先") are standard high-confidence textbook content. `xcodebuild build`+`test` green (12/12). Also hit one real compile error this batch (used `.evaluation` — a `SubjectiveQuestionType` case — where a `MemoryCardType` was expected for a `kp()` call); fixed to `.template`. `MemoryCardType` only has `.formula/.map/.boundary/.process/.template` — don't confuse it with `SubjectiveQuestionType`.
- [x] **Batch ⑤ (2026-06-22):** Added 选择性必修3 深化 under `resourceSecurity`: 耕地与矿产资源安全(藏粮于地/藏粮于技/战略性矿产 n34), 环境安全与全球气候变化(n35), 海洋权益与国家安全(n36). 6 new knowledge points (k2401-k2406, `k24xx` band). 14 new authored MCQs, 6 new authored subjective questions. `MainLineData.nodes` grew 33→36; sprint renumbered 32/33→35/36. **Confidence flag:** k2406 (海洋权益维护与国家安全) deliberately stays at the generic textbook level (资源/航道/国防 角度) and avoids any specific geopolitical claims, disputed-territory details, or precise official phrasing — this is a sovereignty/foreign-affairs-adjacent topic where precision matters; content intentionally does not go further than standard textbook framing. First batch to get all tests green on the first try (careful 4-point counting paid off).
- [x] **Batch ⑥ (2026-06-22):** Added `regionalChina` topic (new `GeographyTopic` case, plus `regionalWorld` added proactively for batch ⑦) and 6 region-case nodes: 东北黑土地与老工业基地(n37), 西北荒漠化与绿洲农业(n38), 青藏高寒生态与中华水塔(n39), 长三角一体化(n40), 珠三角产业升级(n41), 黄河流域生态保护和高质量发展(n42). 12 new knowledge points (k3001-k3012, `k30xx` band). 31 new authored MCQs, 12 new authored subjective questions. `MainLineData.nodes` grew 36→42; sprint renumbered 35/36→41/42. **Architecture note:** `AuthoredSubjectiveQuestionData.swift` had grown to 453 lines (same problem the original `AuthoredPracticeData.swift`/`GeogContentData.swift` had) — split it the same way: `+Core.swift` (enum/sq()/assembly) + `+Original.swift` (legacy 11 mixed-module items) + `+Batch1..6.swift` (one file per delivery batch, since the original content predates the curriculum-module split and isn't cleanly re-groupable by module without churn). Future essay batches should keep following this **per-batch** file convention for `AuthoredSubjectiveQuestionData`, separate from the **per-curriculum-module** convention already used for `MainLineData`/`AuthoredQuestionData` — they don't have to match.

### Phase 4 — Retire generated filler + tighten tests
- [ ] Once all knowledge points (old + new) clear the authored-question floor, delete `QuestionBank.generated`/`SubjectiveQuestionData.generated` and the `ExamPracticeData` fallback branches.
- [ ] Raise `GeogApexTests` per-point minimums and add anti-placeholder assertions (no shared `BossDuel`/`MaterialCase` material strings).

### Phase 5 — Visual diagram content pass
- [ ] Attach concrete `GeoDiagram` specs to high-value existing/new questions that currently only describe a chart/map in text.

### Phase 6 — Pre-launch compliance & QA
- [ ] Draft 隐私政策/用户协议/内购说明 text (placeholders for domain/email/entity), `PrivacyInfo.xcprivacy`, real-device/dark-mode/iPad/StoreKit-sandbox checklist, final `xcodebuild build`+`test` pass.

## Progress Log

- 2026-06-22: Completed full content/design audit (coverage gaps, generated-filler question design issue, BossDuel placeholder material, deep-explanation honesty bug, missing visual assets, missing compliance docs, stale memory file). Plan approved by user. Started Phase 1: fixed pre-existing test regression (7 subjective questions with <4 answer points), softened one fabricated statistic, added `isHandAuthored` honesty flag, fixed `resourceSecurity` exam-blueprint gap with one new authored subjective question, replaced this memory file. `xcodebuild test` green (12/12) before and after Phase 1 changes.
