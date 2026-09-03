import SwiftUI

struct MusicCreditsView: View {
    @Environment(\.dismiss) var dismiss

    private struct Credit: Identifiable {
        let id = UUID()
        let track: String
        let artist: String
        let license: String
        /// Terms the track is used under. CC BY and CC BY-SA both require the
        /// license to be linked alongside the attribution.
        let licenseURL: String
    }

    private struct CreditSection: Identifiable {
        let id = UUID()
        let title: String
        let credits: [Credit]
    }

    private enum License {
        static let by3 = "https://creativecommons.org/licenses/by/3.0/"
        static let bySA3 = "https://creativecommons.org/licenses/by-sa/3.0/"
        static let by4 = "https://creativecommons.org/licenses/by/4.0/"
        static let cc0 = "https://creativecommons.org/publicdomain/zero/1.0/"
        static let chosicSFX = "https://www.chosic.com/free-music/sound-effects/"
    }

    private let sections: [CreditSection] = [
        CreditSection(title: "Music", credits: [
            Credit(track: "Arnor", artist: "Alex-Productions",
                   license: "CC BY 3.0", licenseURL: License.by3),
            Credit(track: "Beauty", artist: "MaxKoMusic",
                   license: "CC BY-SA 3.0", licenseURL: License.bySA3),
            Credit(track: "Evening Improvisation (with Ethera)", artist: "Spheriá",
                   license: "CC BY-SA 3.0", licenseURL: License.bySA3),
            Credit(track: "Golden Hour", artist: "Purrple Cat",
                   license: "CC BY-SA 3.0", licenseURL: License.bySA3),
            Credit(track: "Moonlight", artist: "Scott Buckley",
                   license: "CC BY 4.0", licenseURL: License.by4),
            Credit(track: "The Long Way Home", artist: "Alex-Productions",
                   license: "CC BY 3.0", licenseURL: License.by3),
            Credit(track: "Transcendence", artist: "Alexander Nakarada",
                   license: "CC BY 4.0", licenseURL: License.by4),
        ]),
        CreditSection(title: "Ambience", credits: [
            Credit(track: "Morning Surf at Boracay", artist: "nervousneal · Freesound",
                   license: "CC0 public domain", licenseURL: License.cc0),
            Credit(track: "Rain", artist: "Chosic sound effects",
                   license: "Free for commercial use", licenseURL: License.chosicSFX),
        ]),
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Text("Music credits")
                        .font(.resDisplay)
                        .foregroundColor(.resText)

                    Spacer()

                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 15, weight: .medium))
                            .foregroundColor(.resTextMuted)
                    }
                }
                .padding(.horizontal, ResSpacing.screen)
                .padding(.top, 28)
                .padding(.bottom, 8)

                Text("The music and ambience in Resonance are by these generous artists.")
                    .font(.resBodySm)
                    .foregroundColor(.resTextSoft)
                    .padding(.horizontal, ResSpacing.screen)
                    .padding(.bottom, 24)

                ForEach(Array(sections.enumerated()), id: \.element.id) { sectionIndex, section in
                    Text(section.title.uppercased())
                        .font(.resMicro)
                        .foregroundColor(.resTextMuted)
                        .kerning(0.07)
                        .padding(.horizontal, ResSpacing.screen)
                        .padding(.top, sectionIndex == 0 ? 0 : 24)
                        .padding(.bottom, 4)

                    creditCard(for: section)
                        .padding(.horizontal, ResSpacing.screen)
                }

                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 0) {
                        Text("Music promoted by ")
                            .font(.resCaption)
                            .foregroundColor(.resTextMuted)

                        if let url = URL(string: "https://www.chosic.com/") {
                            Link("chosic.com", destination: url)
                                .font(.resCaption)
                                .foregroundColor(.resSage)
                        }
                    }

                    Text("Tap a license to read its terms.")
                        .font(.resCaption)
                        .foregroundColor(.resTextMuted)
                }
                .padding(.horizontal, ResSpacing.screen)
                .padding(.top, 16)
                .padding(.bottom, 32)
            }
        }
        .background(Color.resBg)
    }

    private func creditCard(for section: CreditSection) -> some View {
        VStack(spacing: 0) {
            ForEach(Array(section.credits.enumerated()), id: \.element.id) { index, credit in
                VStack(alignment: .leading, spacing: 3) {
                    Text(credit.track)
                        .font(.resSerif16)
                        .foregroundColor(.resText)

                    HStack(spacing: 0) {
                        Text("\(credit.artist) · ")
                            .font(.resCaption)
                            .foregroundColor(.resTextMuted)

                        if let url = URL(string: credit.licenseURL) {
                            Link(credit.license, destination: url)
                                .font(.resCaption)
                                .foregroundColor(.resSage)
                        } else {
                            Text(credit.license)
                                .font(.resCaption)
                                .foregroundColor(.resTextMuted)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 18)
                .padding(.vertical, 14)

                if index < section.credits.count - 1 {
                    Divider()
                        .background(Color.resBorder)
                        .padding(.leading, 18)
                }
            }
        }
        .background(Color.resCard)
        .overlay(
            RoundedRectangle(cornerRadius: ResRadius.md)
                .stroke(Color.resBorder, lineWidth: 1)
        )
        .cornerRadius(ResRadius.md)
    }
}
