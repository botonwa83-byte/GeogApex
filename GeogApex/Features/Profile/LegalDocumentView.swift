import SwiftUI

struct LegalDocumentView: View {
    let title: String
    let markdown: String

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.md) {
                Text(LegalDocuments.placeholderNotice)
                    .font(.caption)
                    .foregroundColor(.apexGold)
                    .padding(Spacing.sm)
                    .background(Color.apexGold.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner))

                ForEach(Array(paragraphs.enumerated()), id: \.offset) { _, line in
                    renderLine(line)
                }
            }
            .padding(Spacing.lg)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var paragraphs: [String] {
        markdown.components(separatedBy: "\n").map { $0.trimmingCharacters(in: .whitespaces) }
    }

    @ViewBuilder
    private func renderLine(_ line: String) -> some View {
        if line.hasPrefix("# ") {
            Text(line.dropFirst(2))
                .font(.title2.weight(.bold))
                .padding(.top, Spacing.sm)
        } else if line.hasPrefix("## ") {
            Text(line.dropFirst(3))
                .font(.headline)
                .padding(.top, Spacing.sm)
        } else if line.hasPrefix("- ") {
            HStack(alignment: .top, spacing: Spacing.sm) {
                Text("•")
                Text(line.dropFirst(2))
            }
            .font(.subheadline)
            .foregroundColor(.secondary)
        } else if line.isEmpty {
            Spacer().frame(height: 2)
        } else {
            Text(line)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}
