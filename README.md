# Rana Maps SDK for iOS

Rana maps for SwiftUI/UIKit on iOS 17+. Release **0.5.0** (Stable).

## Install

In Xcode → File → Add Package Dependencies, use `https://github.com/jeremiahseun/RanaMapsSDK.git`,
select exact version **0.5.0** and add **RanaMapsSDK**. Device/simulator frameworks download automatically
with SHA-256 verification. For SwiftPM:

```swift
// In Package.dependencies:
.package(url: "https://github.com/jeremiahseun/RanaMapsSDK.git", exact: "0.5.0")
// In your target dependencies:
.product(name: "RanaMapsSDK", package: "RanaMapsSDK")
```

For CocoaPods, add this to your app target in the Podfile and run `pod install`. The SDK comes from Rana's own
server because CocoaPods no longer accepts new releases:

```ruby
pod 'RanaMapsSDK', :podspec => 'https://assets.ranamaps.com/sdk/ios/0.5.0/RanaMapsSDK.podspec'
```

Use one dependency manager only. Import `RanaMapsSDK`. Use a public Rana key restricted to your bundle identifier;
never embed a secret key. See [keys and security](https://developers.ranamaps.com/api/v1/keys-and-security/).

## First map

Configure the SDK once at launch, before you create any map, then show a `RanaMap`:

```swift
import RanaMapsSDK
import SwiftUI
import UIKit

final class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        do { try RanaMaps.configure(apiKey: "pk_live_…") } // load it from your build configuration
        catch { print("Rana Maps setup failed: \(error)") }
        return true
    }
}

@main
struct MapApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        WindowGroup {
            RanaMap(style: .day, center: LatLng(lat: 6.5244, lng: 3.3792), zoom: 12) { map in
                map.addMarker(at: LatLng(lat: 6.5095, lng: 3.3711), content: .badge("₦2,500"))
            }
            // "© Rana Maps © OpenStreetMap" stays on the map.
        }
    }
}
```

## Included

- Maps, camera/gestures/events, markers, vehicles, styled GeoJSON and native offline regions.
- Dynamic viewport padding for sheets and compact Rana attribution.
- Smooth location, vehicle course/walking compass and route-aware movement.
- Optional rerouting with normal directions usage, cooldown/backoff and cancellation.
- Explicit-consent measured journey contributions (Beta), off by default and separate from diagnostics.

Use the location puck for the traveller; avoid duplicating it with a vehicle marker. Keep attribution visible.
The host owns permission, trip UI, route lines and contribution consent.

The SDK is Stable. In the service client, Places and journey traces are Beta; forward geocoding and Trip Insights
are Alpha; reverse geocoding, directions, matrix and snap to roads are Stable. See
[API stability](https://developers.ranamaps.com/api/v1/stability/).

Read the [SDK guide](https://developers.ranamaps.com/sdks/ios/),
[privacy contract](https://developers.ranamaps.com/api/v1/telemetry-and-privacy/) and
[release notes](https://developers.ranamaps.com/changelog/). See LICENSE.md and NOTICES.md for terms.
