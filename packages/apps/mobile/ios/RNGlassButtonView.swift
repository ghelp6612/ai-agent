import UIKit
import React

@objc(RNGlassButtonView)
final class RNGlassButtonView: UIButton {

  @objc var titleText: NSString = "" { didSet { applyConfig() } }
  /// "glass" | "prominent" | "clear" | "prominentClear"
  @objc var variant: NSString = "glass" { didSet { applyConfig() } }
  @objc var disabled: Bool = false { didSet { isEnabled = !disabled; applyConfig() } }
  @objc var onGlassPress: RCTDirectEventBlock?

  override init(frame: CGRect) {
    super.init(frame: frame)
    commonInit()
  }

  required init?(coder: NSCoder) {
    super.init(coder: coder)
    commonInit()
  }

  private func commonInit() {
    addTarget(self, action: #selector(tapped), for: .touchUpInside)
    applyConfig()
  }

  @objc private func tapped() {
    onGlassPress?(["value": 1]) // 你随便传点东西也行
  }

  private func applyConfig() {
    var config: UIButton.Configuration

    if #available(iOS 26.0, *) {
      switch variant as String {
      case "prominent":
        config = .prominentGlass()     // iOS 26+ Liquid Glass prominent :contentReference[oaicite:1]{index=1}
      case "clear":
        config = .clearGlass()
      case "prominentClear":
        config = .prominentClearGlass()
      default:
        config = .glass()
      }
    } else {
      // 低版本 fallback：用 iOS 15+ 的配置系统 :contentReference[oaicite:2]{index=2}
      config = .filled()
      config.cornerStyle = .capsule
    }

    config.title = titleText as String
    self.configuration = config
  }
}

