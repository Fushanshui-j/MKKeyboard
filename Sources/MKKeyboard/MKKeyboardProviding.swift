import UIKit

@MainActor
public protocol MKKeyboardProviding: AnyObject {
    var isEnableIQKeyboard: Bool { get }
    var isEnableIQAutoToolbar: Bool { get }
    var keyboardShouldResignOnTouchOutside: Bool { get }
}

public extension MKKeyboardProviding where Self: UIViewController {
    var keyboardConfiguration: MKKeyboardConfiguration {
        .init(isEnabled: isEnableIQKeyboard, isAutoToolbarEnabled: isEnableIQAutoToolbar,
              shouldResignOnTouchOutside: keyboardShouldResignOnTouchOutside)
    }

    /// 页面完全显示时应用全部开关，false 也要写入，避免沿用上一页的设置。
    func applyPageKeyboardConfiguration() {
        keyboardConfiguration.apply()
    }

    func clearPageKeyboardConfiguration() {
        MKKeyboardConfiguration(shouldResignOnTouchOutside: false).apply()
    }
}
