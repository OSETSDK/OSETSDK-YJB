Pod::Spec.new do |s|
  s.name = 'OSETSDK-YJB'
  s.version = '7.0.4.7'
  s.summary = 'OSET iOS SDK'
  s.homepage = 'https://github.com/OSETSDK/OSETSDK-YJB'
  s.license = { :type => 'MIT' }
  s.author = { 'shenshi' => 'yaohaofei@shenshiads.com' }
  s.source = { :git => 'ssh://git@github.com/OSETSDK/OSETSDK-YJB.git',
               :commit => 'df012204d5d4315fdbad226886455879a96a02f4' }
  s.prepare_command = <<-'CMD'
    set -eu
    printf '%s  %s\n' 'e7735c072a9591a89c10b94bbf62036d4889201b994e1fb276508a19d401bd7e' 'OSETSDK-YJB-7.0.4.7.zip' | shasum -a 256 -c -
    unzip -oq OSETSDK-YJB-7.0.4.7.zip
  CMD
  s.ios.deployment_target = '12.0'
  s.vendored_frameworks = 'OSETSDK-YJB/OSETSDK.xcframework'
  s.static_framework = true
  s.resource_bundles = { 'OSETResources' => ['OSETSDK-YJB/OSETSDK.bundle', 'OSETSDK-YJB/PrivacyInfo.xcprivacy'] }
  s.resources = ['OSETSDK-YJB/AdSetQDLAdBundle.bundle', 'OSETSDK-YJB/AdSetQDLAdSDKPrivacy.bundle']
  s.preserve_paths = 'OSETSDK-YJB/ThirdPartyNotices/**/*'
  s.frameworks = 'UIKit', 'CoreLocation', 'SystemConfiguration', 'CoreGraphics', 'CoreMotion',
                 'CoreTelephony', 'AdSupport', 'QuartzCore', 'WebKit', 'MessageUI',
                 'SafariServices', 'AVFoundation', 'EventKit', 'CoreMedia', 'StoreKit',
                 'Accelerate', 'CFNetwork', 'CoreFoundation', 'Foundation', 'ImageIO',
                 'JavaScriptCore', 'LocalAuthentication', 'MobileCoreServices', 'Security'
  s.weak_frameworks = 'DeviceCheck'
  s.libraries = 'z', 'sqlite3', 'c++'
  s.user_target_xcconfig = { 'OTHER_LDFLAGS' => '-ObjC' }
end
