# OSETSDK-YJB 7.0.4.7

在 Podfile 顶层添加 OSET Specs，在现有 App target 加入 SDK。

```ruby
source 'https://github.com/OSETSDK/Specs.git'
source 'https://cdn.cocoapods.org/'

target 'YourApp' do
  pod 'OSETSDK-YJB', '7.0.4.7'
end
```

运行 `pod install --repo-update`。安装时 CocoaPods 会校验交付包并自动解包。

需要手工接入时，可下载 [iOS SDK](OSETSDK-YJB-7.0.4.7.zip) 和 [SHA-256 校验文件](OSETSDK-YJB-7.0.4.7.zip.sha256)。支持真机 arm64 和模拟器 arm64、x86_64。
