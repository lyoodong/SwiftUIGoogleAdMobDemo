import UIKit
import GoogleMobileAds
import LBTATools

class NativeAdLargeBannerView: NativeAdView {
    let adTag: UILabel = UILabel(text: "AD", font: .systemFont(ofSize: 11, weight: .semibold), textColor: .white, textAlignment: .center)
    let iconImageView = UIImageView()
    let headlineLabel = UILabel(text: "", font: .systemFont(ofSize: 15, weight: .medium), textColor: .label)
    let media = MediaView()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
    }
    
    func setupViews() {
        self.iconView = iconImageView
        self.headlineView = headlineLabel
        self.mediaView = media
        
        adTag.withWidth(20)
        adTag.backgroundColor = .blue
        adTag.layer.cornerRadius = 2
        adTag.clipsToBounds = true
        
        iconImageView.withWidth(40)
        iconImageView.heightAnchor.constraint(equalTo: iconImageView.widthAnchor, multiplier: 1).isActive = true
        iconImageView.clipsToBounds = true
        
        headlineLabel.numberOfLines = 0
        
        let headerStack = hstack(adTag, headlineLabel, spacing: 4)
        let infoStack = hstack(iconImageView, headerStack, spacing: 8, alignment: .center, distribution: .fill)
        stack(media, infoStack).withMargins(.allSides(8))
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
