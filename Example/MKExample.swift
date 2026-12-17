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
