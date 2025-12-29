import UIKit
import React

// 注意：这里把 Manager 暴露给 ObjC 的名字叫 RNGlassButton
@objc(RNGlassButton)
final class RNGlassButtonManager: RCTViewManager {

  override func view() -> UIView! {
    return RNGlassButtonView()
  }

  override static func requiresMainQueueSetup() -> Bool {
    true
  }
}
