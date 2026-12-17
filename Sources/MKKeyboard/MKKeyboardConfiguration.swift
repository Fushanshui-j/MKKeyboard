import UIKit
#if !targetEnvironment(macCatalyst)
import IQKeyboardManagerSwift
import IQKeyboardToolbarManager
#endif

/// 页面的 IQKeyboard 行为开关，具体应用时机由控制器生命周期管理。

public struct MKKeyboardConfiguration: Equatable, Sendable {
    public var isEnabled: Bool
    public var isAutoToolbarEnabled: Bool
    public var shouldResignOnTouchOutside: Bool

    public init(isEnabled: Bool = false, isAutoToolbarEnabled: Bool = false,
                shouldResignOnTouchOutside: Bool = true) {
        self.isEnabled = isEnabled
        self.isAutoToolbarEnabled = isAutoToolbarEnabled
        self.shouldResignOnTouchOutside = shouldResignOnTouchOutside
    }

    /// 更新 IQ 的共享实例。Mac Catalyst 保留配置但不操作键盘。
    @MainActor public func apply() {
        #if !targetEnvironment(macCatalyst)
        IQKeyboardManager.shared.isEnabled = isEnabled
        IQKeyboardToolbarManager.shared.isEnabled = isAutoToolbarEnabled
        IQKeyboardManager.shared.resignOnTouchOutside = shouldResignOnTouchOutside
        #endif
    }
}
