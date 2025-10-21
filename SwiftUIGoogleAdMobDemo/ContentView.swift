//
//  ContentView.swift
//  SwiftUIGoogleAdMobDemo
//
//  Created by Dongwan Ryoo on 10/21/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var nativeAdService = NativeAdService(adUnitID: "ca-app-pub-3940256099942544/3986624511") // Test Id for native ads
    var body: some View {
        VStack {
            refreshButton()
            bannerSection()
            largeBannerSection()
        }
        .onAppear {
            nativeAdService.refreshAd()
        }
    }
    
    private func refreshButton() -> some View {
        let action = { nativeAdService.refreshAd() }
        let label = { Text("refresh") }
        
        return Button(action: action, label: label)
    }
    
    private func bannerSection() -> some View {
        VStack() {
            sectionTitle(for: "banner")
            Divider()
            banner()
        }
    }
    
    private func largeBannerSection() -> some View {
        VStack {
            sectionTitle(for: "large banner")
            Divider()
            largeBanner()
        }
    }
    
    private func sectionTitle(for title: String) -> some View {
        HStack {
            Text(title)
            Spacer()
        }
    }
    
    @ViewBuilder
    private func banner() -> some View {
        if let nativeAd = nativeAdService.nativeAd {
            NativeAdViewFactory(type: .banner, nativeAd: nativeAd)
                .frame(height: 80)
                .background(Color(UIColor.secondarySystemBackground))
                .padding(.bottom, 40)
                .padding(.horizontal, 16)
        }
    }
    
    @ViewBuilder
    private func largeBanner() -> some View {
        if let nativeAd = nativeAdService.nativeAd {
            NativeAdViewFactory(type: .largeBanner, nativeAd: nativeAd)
                .frame(height: 320)
                .background(Color(UIColor.secondarySystemBackground))
                .padding(.horizontal, 16)
        }
    }
}
