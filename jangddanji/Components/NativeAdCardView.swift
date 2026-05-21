import SwiftUI
import GoogleMobileAds

// MARK: - SwiftUI Card Wrapper

struct NativeAdCardView: View {
    let nativeAd: GADNativeAd

    var body: some View {
        NativeAdRepresentable(nativeAd: nativeAd)
            .frame(height: 84)
            .background(AppColors.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
    }
}

// MARK: - UIViewRepresentable

private struct NativeAdRepresentable: UIViewRepresentable {
    let nativeAd: GADNativeAd

    func makeUIView(context: Context) -> GADNativeAdView {
        let adView = GADNativeAdView()
        adView.backgroundColor = .white
        adView.layer.cornerRadius = 12
        adView.clipsToBounds = true

        // AD badge (top-right)
        let adBadge = PaddedLabel()
        adBadge.text = "AD"
        adBadge.font = UIFont(name: "HakgyoansimBadasseugiTTF-B", size: 9) ?? .boldSystemFont(ofSize: 9)
        adBadge.textColor = .white
        adBadge.backgroundColor = UIColor(red: 0.227, green: 0.604, blue: 0.420, alpha: 0.7)
        adBadge.layer.cornerRadius = 6
        adBadge.clipsToBounds = true
        adBadge.textAlignment = .center
        adBadge.translatesAutoresizingMaskIntoConstraints = false
        adView.addSubview(adBadge)

        // Icon
        let iconView = UIImageView()
        iconView.contentMode = .scaleAspectFill
        iconView.layer.cornerRadius = 8
        iconView.clipsToBounds = true
        iconView.translatesAutoresizingMaskIntoConstraints = false
        adView.addSubview(iconView)
        adView.iconView = iconView

        // Headline
        let headlineLabel = UILabel()
        headlineLabel.font = UIFont(name: "HakgyoansimBadasseugiTTF-B", size: 14) ?? .boldSystemFont(ofSize: 14)
        headlineLabel.textColor = .black
        headlineLabel.numberOfLines = 1
        headlineLabel.translatesAutoresizingMaskIntoConstraints = false
        adView.addSubview(headlineLabel)
        adView.headlineView = headlineLabel

        // Body
        let bodyLabel = UILabel()
        bodyLabel.font = UIFont(name: "HakgyoansimBadasseugiTTF-L", size: 12) ?? .systemFont(ofSize: 12)
        bodyLabel.textColor = .gray
        bodyLabel.numberOfLines = 2
        bodyLabel.translatesAutoresizingMaskIntoConstraints = false
        adView.addSubview(bodyLabel)
        adView.bodyView = bodyLabel

        NSLayoutConstraint.activate([
            // AD badge — top-right
            adBadge.topAnchor.constraint(equalTo: adView.topAnchor, constant: 8),
            adBadge.trailingAnchor.constraint(equalTo: adView.trailingAnchor, constant: -10),
            adBadge.widthAnchor.constraint(greaterThanOrEqualToConstant: 24),
            adBadge.heightAnchor.constraint(equalToConstant: 14),

            // Icon — leading, vertically centered
            iconView.centerYAnchor.constraint(equalTo: adView.centerYAnchor),
            iconView.leadingAnchor.constraint(equalTo: adView.leadingAnchor, constant: 12),
            iconView.widthAnchor.constraint(equalToConstant: 44),
            iconView.heightAnchor.constraint(equalToConstant: 44),

            // Headline — right of icon, near top
            headlineLabel.topAnchor.constraint(equalTo: adView.topAnchor, constant: 12),
            headlineLabel.leadingAnchor.constraint(equalTo: iconView.trailingAnchor, constant: 10),
            headlineLabel.trailingAnchor.constraint(lessThanOrEqualTo: adBadge.leadingAnchor, constant: -8),

            // Body — below headline
            bodyLabel.topAnchor.constraint(equalTo: headlineLabel.bottomAnchor, constant: 2),
            bodyLabel.leadingAnchor.constraint(equalTo: headlineLabel.leadingAnchor),
            bodyLabel.trailingAnchor.constraint(equalTo: adView.trailingAnchor, constant: -12),
            bodyLabel.bottomAnchor.constraint(lessThanOrEqualTo: adView.bottomAnchor, constant: -10),
        ])

        return adView
    }

    func updateUIView(_ adView: GADNativeAdView, context: Context) {
        adView.nativeAd = nativeAd

        (adView.headlineView as? UILabel)?.text = nativeAd.headline
        (adView.bodyView as? UILabel)?.text = nativeAd.body
        (adView.iconView as? UIImageView)?.image = nativeAd.icon?.image

        // rootViewController for click handling
        if let windowScene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene }).first,
           let rootVC = windowScene.windows.first?.rootViewController {
            nativeAd.rootViewController = rootVC
        }
    }
}

// MARK: - Padded Label for AD badge

private class PaddedLabel: UILabel {
    override var intrinsicContentSize: CGSize {
        let size = super.intrinsicContentSize
        return CGSize(width: size.width + 10, height: size.height + 2)
    }
}
