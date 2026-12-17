# MKKeyboard

按页面配置 IQKeyboardManager 和键盘工具栏。支持 iOS 16 及以上，使用 Swift 6.2 工具链。

## 运行完整示例

```bash
git clone https://github.com/Fushanshui-j/MKKeyboard.git
open MKKeyboard/Example/MKKeyboardExample.xcodeproj
```

用支持 Swift 6.2 的 Xcode 打开[示例工程](Example/MKKeyboardExample.xcodeproj)，选择 **MKKeyboardExample** 和 iOS 16 或更高版本的 iPhone 模拟器，按 **⌘R**。工程直接引用仓库内的组件源码。首次解析第三方依赖时需要联网，真机运行还需选择签名团队。

[查看完整示例源码](Example/Example.swift) · 集成到已有 App 时，只需参考页面和调用逻辑，保留自己项目的 App 入口。

<img src="Docs/Example.jpg" width="280" alt="MKKeyboard 示例在 iPhone 模拟器中的运行效果">

### 操作步骤与预期结果

编辑页故意把输入框放在底部，便于观察打开软件键盘后的布局。先保持三个开关都打开，再每次只关闭一项。切换时示例会主动结束编辑，重新点击签名框即可观察新配置。

| 操作 | 观察点 |
| --- | --- |
| 点击「个性签名」 | 开启避让时，检查输入框是否仍在键盘上方 |
| 关闭自动工具栏，再点昵称 | 对比键盘上方的 IQ 工具栏。系统联想栏由输入法控制 |
| 关闭轻点空白收起 | 轻点页面空白处，键盘应保持；按 Return 收起 |
| 关闭避让 | 对比签名框位置。若设备窗口足够高没有遮挡，可能无需移动 |

`MKEditor` 直接从三个 UISwitch 读取配置。视图显示、运行时切换、页面离开分别对应应用、重新应用、清除三个时机。

## 集成

### Swift Package Manager

在 Xcode 的 Add Package Dependencies 中输入 `https://github.com/Fushanshui-j/MKKeyboard.git`，选择分支 `master`，将 `MKKeyboard` 添加到 App Target。手写 Package.swift 时，分别加入以下两项。

```swift
// Package.dependencies
.package(url: "https://github.com/Fushanshui-j/MKKeyboard.git", branch: "master")

// target.dependencies
.product(name: "MKKeyboard", package: "MKKeyboard")
```

### CocoaPods

```ruby
pod 'MKKeyboard', :git => 'https://github.com/Fushanshui-j/MKKeyboard.git', :branch => 'master'
```

执行 `pod install` 后打开工作区。两种方式任选其一。

## 键盘行为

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

## 作者与许可

[Fushanshui](https://github.com/Fushanshui-j) · [LICENSE](LICENSE)
