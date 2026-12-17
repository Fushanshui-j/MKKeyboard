import MKKeyboard
import UIKit

@main
final class MKAppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     configurationForConnecting session: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let configuration = UISceneConfiguration(name: nil, sessionRole: session.role)
        configuration.delegateClass = MKSceneDelegate.self
        return configuration
    }
}

final class MKSceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        guard let scene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: scene)
        window.rootViewController = UINavigationController(rootViewController: MKEditor())
        window.tintColor = .systemIndigo
        window.makeKeyAndVisible()
        self.window = window
    }
}

// MARK: - MKKeyboard 使用示例

final class MKEditor: UIViewController, MKKeyboardProviding {
    private let avoid = UISwitch()
    private let toolbar = UISwitch()
    private let dismissOutside = UISwitch()
    var isEnableIQKeyboard: Bool { avoid.isOn }
    var isEnableIQAutoToolbar: Bool { toolbar.isOn }
    var keyboardShouldResignOnTouchOutside: Bool { dismissOutside.isOn }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "编辑名片"
        view.backgroundColor = .systemBackground
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 18
        for (name, toggle) in [("键盘避让", avoid), ("自动工具栏", toolbar), ("轻点空白收起", dismissOutside)] {
            let label = UILabel()
            label.text = name
            toggle.isOn = true
            toggle.onTintColor = .systemIndigo
            toggle.addAction(UIAction { [weak self] _ in
                self?.view.endEditing(true)
                self?.applyPageKeyboardConfiguration()
            }, for: .valueChanged)
            stack.addArrangedSubview(UIStackView(arrangedSubviews: [label, toggle]))
        }
        let hint = UILabel()
        hint.text = "先点击底部的签名，再切换开关并重新聚焦，对比键盘行为。"
        hint.numberOfLines = 0
        hint.textColor = .secondaryLabel
        stack.addArrangedSubview(hint)
        let fields = UIStackView()
        fields.axis = .vertical
        fields.spacing = 12
        for name in ["昵称", "个性签名"] {
            let field = UITextField()
            field.placeholder = name
            field.borderStyle = .roundedRect
            field.heightAnchor.constraint(equalToConstant: 44).isActive = true
            field.addAction(UIAction { [weak field] _ in field?.resignFirstResponder() }, for: .editingDidEndOnExit)
            fields.addArrangedSubview(field)
        }
        for group in [stack, fields] {
            view.addSubview(group)
            group.translatesAutoresizingMaskIntoConstraints = false
            group.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor).isActive = true
            group.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor).isActive = true
        }
        stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24).isActive = true
        fields.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20).isActive = true
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        applyPageKeyboardConfiguration()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        clearPageKeyboardConfiguration()
    }
}
