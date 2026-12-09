Pod::Spec.new do |s|

  s.name          = "HaishinKit"
  s.version       = "3.0-hikcam"
  s.summary       = "Camera and Microphone streaming library via RTMP for iOS, macOS, tvOS and visionOS."
  s.swift_version = "5.10"

  s.description  = <<-DESC
  HaishinKit. Camera and Microphone streaming library via RTMP for iOS, macOS, tvOS and visionOS.
  HikCam fork: based on upstream main HEAD, podspec restored for CocoaPods integration.
  DESC

  s.homepage     = "https://github.com/cjwl0106/HaishinKit.swift"
  s.license      = "New BSD"
  s.author       = { "cjwl0106" => "cjwl0106@users.noreply.github.com" }
  s.authors      = { "cjwl0106" => "cjwl0106@users.noreply.github.com" }
  s.source       = { :git => "https://github.com/cjwl0106/HaishinKit.swift.git", :branch => "hikcam" }

  s.ios.deployment_target = "15.0"
  s.osx.deployment_target = "12.0"
  s.tvos.deployment_target = "15.0"
  s.visionos.deployment_target = "1.3"

  # subspec 名即 framework/模块名，与 SPM 版模块划分保持一致：
  # 核心模块 import HaishinKit，RTMP 类型在 import RTMPHaishinKit
  s.default_subspecs = 'HaishinKit', 'RTMPHaishinKit'

  s.subspec 'HaishinKit' do |core|
    core.source_files = "HaishinKit/Sources/**/*.swift"
    core.dependency 'Logboard', '~> 2.6.0'
  end

  s.subspec 'RTMPHaishinKit' do |rtmp|
    rtmp.source_files = "RTMPHaishinKit/Sources/**/*.swift"
    rtmp.dependency 'HaishinKit/Logboard'
    rtmp.dependency 'HaishinKit/HaishinKit'
  end

end
