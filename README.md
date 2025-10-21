### ScreenShot

<img src="https://github.com/user-attachments/assets/0f5262ed-44f3-45db-b8fc-6bc9d7b1f338" width="30%" align="left" />
<img src="https://github.com/user-attachments/assets/31b61547-7550-48c9-bd80-b888338350cc" width="30%" align="left" />
<img src="https://github.com/user-attachments/assets/1676ed3f-8cd0-43a6-92db-683b304d4dae" width="30%" align="left" />

<br clear="all">

---

### Overview

- 구글 애드몹의 Native 광고를 SwiftUI로 구현했습니다.  
- 소형 배너/ 대형 배너 2가지 유형의 UI를 구현했습니다. 

---

### Details

- **NativeAdType**  
    - `Factory`에서 제공되는 `UI` 타입을 `enum`으로 분류했습니다.

- **NativeAdService**  
    - `GoogleMobileAds SDK`에서 네이티브 광고를 호출합니다.  
    - `ObservableObject` 프로토콜을 준수하고 `SDK`로부터 응답받은 `NativeAd`를 퍼블리싱합니다.  
    - `requestInterval`의 단위는 초(`second`)이며,  
      이전 요청으로부터 `requestInterval` 내에 있는 요청은 무시합니다.

- **NativeAdViewFactory**  
    - `NativeAdService`로부터 `NativeAd`를 주입받습니다.  
    - 주입받은 데이터를 `NativeAdType`에 맞게 렌더링합니다.

- **NativeAdBannerView**  
    - 소형 배너 `UI` 구현체입니다.

- **NativeAdLargeBannerView**  
    - 대형 배너 `UI` 구현체입니다.

---

### More
- 본 작업을 실전에 적용해 [독기(1.2) 앱](https://apps.apple.com/kr/app/%EB%8F%85%EA%B8%B0-%EC%88%98%EB%8A%A5-%EA%B5%AD%EC%96%B4-%EB%8F%85%EC%84%9C-%EB%B9%84%EB%AC%B8%ED%95%99-%EA%B8%B0%EC%B6%9C%EB%AC%B8%EC%A0%9C/id6753966506)에 네이티브 광고 기능을 추가했습니다.
- 기존 UX/UI와의 조화를 통해 사용자 경험의 일관성을 유지했습니다.

---

### Package Dependencies

- **AdMob SDK**  
  https://github.com/googleads/swift-package-manager-google-mobile-ads
    
- **UI**  
  https://github.com/bhlvoong/LBTATools

---

### References

- https://github.com/googleads/googleads-mobile-ios-examples

---

### Policy

- 모든 작업은 (10/21/25) 기준의 Google Native 광고 정책을 준수했습니다.  
- `AdUnitID`와 `GADApplicationIdentifier`는 구글에서 제공하는 테스트 값을 사용했습니다.  
- https://support.google.com/admob/answer/6329638?hl=ko#required-ad-elements
