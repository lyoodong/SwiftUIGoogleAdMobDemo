import Foundation
import GoogleMobileAds

enum NativeAdType {
    case banner
    case largeBanner
}

extension NativeAdType {
    var view: NativeAdView {
        switch self {
        case .banner: NativeAdBannerView()
        case .largeBanner: NativeAdLargeBannerView()
        }
    }
}
