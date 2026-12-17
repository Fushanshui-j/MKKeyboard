# MKKeyboard

按页面配置 IQKeyboardManager 和键盘工具栏。支持 iOS 16 及以上，使用 Swift 6.2 工具链。

## 远端接入

在 Xcode 的 Add Package Dependencies 中输入 `https://github.com/Fushanshui-j/MKKeyboard.git`，选择 Branch 并填写 `master`，把 `MKKeyboard` 产品添加到应用 target。

使用 CocoaPods 时，将以下声明放进 Podfile 的应用 target，执行 `pod install` 后打开工作区。多个组件共用的依赖只声明一次。

```ruby
pod 'MKKeyboard', :git => 'https://github.com/Fushanshui-j/MKKeyboard.git', :branch => 'master'
```

## 本地接入

Swift Package Manager 在 Xcode 选择 Add Package Dependencies → Add Local，选择本目录，将 MKKeyboard 添加到应用目标。

CocoaPods 在应用 target 中加入以下内容，按实际目录调整路径并执行 `pod install`。

```ruby
pod 'MKKeyboard', :path => '../MKKeyboard'
```

## 运行案例 · 编辑页底部输入框

以下步骤使用 UIKit App。将 [MKExample.swift](Example/MKExample.swift) 加入应用 target，在 SceneDelegate 已创建 UIWindow、调用 makeKeyAndVisible() 之前设置根控制器。示例文件没有独立的 Xcode 工程，每次只加入当前组件的示例。

```swift
window?.rootViewController = UINavigationController(rootViewController: MKEditor())
```

示例文件演示配置生命周期。为了直观看到键盘避让，将下面的方法加到 `MKEditor` 类内。

```swift
override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .systemBackground
    let field = UITextField()
    field.placeholder = "点击输入备注"
    field.borderStyle = .roundedRect
    field.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(field)
    NSLayoutConstraint.activate([
        field.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
        field.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
        field.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16)
    ])
}
```

先点击底部输入框，观察输入框位置、键盘上方的工具栏，再点页面空白处。每次只修改一个属性并重新进入页面。

| 属性 | 设为 true 时的观察点 |
| --- | --- |
| isEnableIQKeyboard | 键盘可能遮挡输入框时，IQ 尝试调整页面位置 |
| isEnableIQAutoToolbar | 键盘上方可见自动工具栏 |
| keyboardShouldResignOnTouchOutside | 点击输入框以外的空白区域收起键盘 |

模拟器没有出现软键盘时可按 ⌘K 切换。离开页面时清除设置，在 `viewDidAppear` 重新应用，这样取消侧滑返回后也能恢复当前页配置。清除操作会将三个开关全部关闭，不会保存先前页面的设置。

## 怎样选择接入方式

| 当前页面 | 建议入口 |
| --- | --- |
| 普通 UIViewController | 遵守 `MKKeyboardProviding`，按下方示例转发生命周期 |
| 已继承 MKBaseViewController | 只重写三个开关，基类负责应用和清理 |
| MKHostingController 承载的 SwiftUI 页面 | 创建宿主或 push 时传入 MKPageConfiguration |
| 自定义容器 | 由容器在可见页面改变时调用 `MKKeyboardConfiguration.apply()` |

### 输入时动态调整

下面演示编辑状态启用键盘避让和工具栏，浏览状态只允许点击空白处收起键盘。在页面完全可见时调用，离开时仍要清理。

```swift
import MKKeyboard

@MainActor
func applyEditingMode(_ editing: Bool) {
    MKKeyboardConfiguration(
        isEnabled: editing,
        isAutoToolbarEnabled: editing,
        shouldResignOnTouchOutside: true
    ).apply()
}
```

配置对象的默认值依次为 false、false、true。只创建配置不会改变键盘行为。若控制器通过协议返回配置，优先更新页面自己的属性再调用 `applyPageKeyboardConfiguration()`，保证下次进入仍能读到同样的值。

**排查页面互相影响**。从有工具栏的编辑页进入没有输入框的详情，返回时先取消一次侧滑，然后完整返回。应只在编辑页看到工具栏。若两个页面都显示，请检查是否有另一处代码在页面离开后继续修改 IQ 的共享设置。

## 示例源码与扩展点

控制器实现三个开关并在显示和离开时分别调用应用和清除方法。也可在主线程直接调用 MKKeyboardConfiguration(isEnabled: true).apply()。设置影响 IQ 共享实例，多窗口应用需要自行协调。Mac Catalyst 下应用操作为空。

[示例源码](Example/MKExample.swift)

```swift
import UIKit
import MKKeyboard

final class MKEditor: UIViewController, MKKeyboardProviding {
    var isEnableIQKeyboard: Bool { true }
    var isEnableIQAutoToolbar: Bool { true }
    var keyboardShouldResignOnTouchOutside: Bool { true }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        applyPageKeyboardConfiguration()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        clearPageKeyboardConfiguration()
    }
}
```

## 作者与许可

[Fushanshui](https://github.com/Fushanshui-j) · [LICENSE](LICENSE)
