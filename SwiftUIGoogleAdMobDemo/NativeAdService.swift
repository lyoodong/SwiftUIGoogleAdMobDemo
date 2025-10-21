import SwiftUI
import Combine
import GoogleMobileAds

class NativeAdService: NSObject, ObservableObject {
    @Published private(set) var nativeAd: NativeAd?
    @Published public var isLoading: Bool = false
    
    private var adLoader: AdLoader!
    private var adUnitID: String
    private var lastRequestTime: Date?
    public var requestInterval: Int

    init(adUnitID: String, requestInterval: Int = 1) {
        self.adUnitID = adUnitID
        self.requestInterval = requestInterval
    }

    func refreshAd() {
        let now = Date()

        if nativeAd == nil, let lastRequest = lastRequestTime, now.timeIntervalSince(lastRequest) < Double(requestInterval) {
            return
        }

        guard !isLoading else {
            return
        }

        isLoading = true
        lastRequestTime = now
        
        let adViewOptions = NativeAdViewAdOptions()
        adViewOptions.preferredAdChoicesPosition = .topLeftCorner
        
        adLoader = AdLoader(adUnitID: adUnitID, rootViewController: nil, adTypes: [.native], options: [adViewOptions])
        adLoader.delegate = self
        adLoader.load(Request())
    }
}

extension NativeAdService: NativeAdLoaderDelegate {
    public func adLoader(_ adLoader: AdLoader, didReceive nativeAd: NativeAd) {
        nativeAd.delegate = self
        nativeAd.mediaContent.videoController.delegate = self
        self.isLoading = false
        self.nativeAd = nativeAd
    }
    
    public func adLoaderDidFinishLoading(_ adLoader: AdLoader) {
        print("\(#function) called")
    }

    public func adLoader(_ adLoader: AdLoader, didFailToReceiveAdWithError error: Error) {
        print("\(#function) called")
        self.isLoading = false
    }
}

// MARK: - VideoControllerDelegate

extension NativeAdService: VideoControllerDelegate {

    public func videoControllerDidPlayVideo(_ videoController: VideoController) {
        print("\(#function) called")
    }

    public func videoControllerDidPauseVideo(_ videoController: VideoController) {
        print("\(#function) called")
    }

    public func videoControllerDidEndVideoPlayback(_ videoController: VideoController) {
        print("\(#function) called")
    }

    public func videoControllerDidMuteVideo(_ videoController: VideoController) {
        print("\(#function) called")
    }

    public func videoControllerDidUnmuteVideo(_ videoController: VideoController) {
        print("\(#function) called")
    }
}

// MARK: - NativeAdDelegate

extension NativeAdService: NativeAdDelegate {
    public func nativeAdDidRecordClick(_ nativeAd: NativeAd) {
        print("\(#function) called")
    }

    public func nativeAdDidRecordImpression(_ nativeAd: NativeAd) {
        print("\(#function) called")
    }

    public func nativeAdWillPresentScreen(_ nativeAd: NativeAd) {
        print("\(#function) called")
    }

    public func nativeAdWillDismissScreen(_ nativeAd: NativeAd) {
        print("\(#function) called")
    }

    public func nativeAdDidDismissScreen(_ nativeAd: NativeAd) {
        print("\(#function) called")
    }
}
