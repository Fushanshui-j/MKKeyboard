Pod::Spec.new do |s|
  s.name = 'MKKeyboard'
  s.version = '1.0.0'
  s.summary = '按页面配置 IQKeyboardManager 和键盘工具栏。'
  s.homepage = 'https://github.com/Fushanshui-j/MKKeyboard'
  s.author = 'Fushanshui'
  s.license = { :type => 'Proprietary', :file => 'LICENSE' }
  s.source = { :git => 'https://github.com/Fushanshui-j/MKKeyboard.git', :tag => s.version.to_s }
  s.ios.deployment_target = '16.0'
  s.swift_version = '6.0'
  s.source_files = 'Sources/MKKeyboard/**/*.swift'
  s.dependency 'IQKeyboardManagerSwift', '~> 8.0'
  s.dependency 'IQKeyboardToolbarManager', '~> 1.0'
end
