# OSETSDK-YJB 7.0.4.7

## CocoaPods 私有源

接入机的 GitHub SSH 账号须有此仓库的读取权限。在 Podfile 顶层添加私有源，在现有 App target 中添加依赖。

```ruby
source 'ssh://git@github.com/OSETSDK/OSETSDK-YJB.git'
source 'https://cdn.cocoapods.org/'

target 'YourApp' do
  pod 'OSETSDK-YJB', '7.0.4.7'
end
```

运行 `pod install --repo-update`。安装会校验交付 ZIP 并自动解包。

## 下载接入

下载 [iOS SDK](OSETSDK-YJB-7.0.4.7.zip) 并解压。包内附静态 XCFramework、资源、隐私清单及接入说明。

```ruby
pod 'OSETSDK-YJB', :path => '/path/to/OSETSDK-YJB'
```

真机支持 arm64，模拟器支持 arm64 和 x86_64。[SHA-256 校验文件](OSETSDK-YJB-7.0.4.7.zip.sha256)
