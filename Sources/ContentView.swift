import SwiftUI

struct StoryCard: Identifiable {
    let id = UUID()
    let tag: String
    let title: String
    let body: String
}

struct ContentView: View {
    private let cards: [StoryCard] = [
        StoryCard(
            tag: "2018 A12 IPHONE",
            title: "NovaCore",
            body: "Targeted for 2018 iPhone X series with A12 chip, iPhone only."
        ),
        StoryCard(
            tag: "STORY PAGER",
            title: "Swipe & Tap",
            body: "Swipe horizontally or tap left and right to move."
        ),
        StoryCard(
            tag: "GITHUB ACTIONS",
            title: "Cloud IPA",
            body: "Generated via XcodeGen and packaged as NovaCore.ipa."
        )
    ]

    @State private var index: Int = 0

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            TabView(selection: $index) {
                ForEach(Array(cards.enumerated()), id: \.element.id) { idx, card in
                    VStack(spacing: 16) {
                        Text(card.tag)
                            .font(.caption.weight(.bold))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.white.opacity(0.15))
                            .foregroundStyle(.white)
                            .clipShape(Capsule())

                        Text(card.title)
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)

                        Text(card.body)
                            .font(.body)
                            .foregroundStyle(.white.opacity(0.82))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 28)
                    }
                    .tag(idx)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            VStack {
                HStack(spacing: 6) {
                    ForEach(cards.indices, id: \.self) { idx in
                        Capsule()
                            .fill(idx <= index ? Color.white : Color.white.opacity(0.25))
                            .frame(height: 3)
                    }
                }
                .padding(.horizontal, 14)
                .padding(.top, 12)

                HStack(spacing: 0) {
                    Color.clear
                        .contentShape(Rectangle())
                        .onTapGesture {
                            if index > 0 {
                                withAnimation { index -= 1 }
                            }
                        }

                    Color.clear
                        .contentShape(Rectangle())
                        .onTapGesture {
                            if index + 1 < cards.count {
                                withAnimation { index += 1 }
                            }
                        }
                }
            }
        }
    }
}
