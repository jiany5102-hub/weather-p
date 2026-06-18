# 构建说明

## 使用 Android Studio 构建（推荐）

1. 安装 Android Studio
2. 打开项目：在 Android Studio 中选择 "Open an Existing Project"，选择 weather 目录
3. 等待 Gradle 同步完成
4. 点击 Build > Build Bundle(s) / APK(s) > Build APK(s)
5. APK 将生成在：`app/build/outputs/apk/release/weatherGD321.apk`

## 使用命令行构建

### Windows:
```bash
gradlew.bat assembleRelease
```

### Linux/Mac:
```bash
chmod +x gradlew
./gradlew assembleRelease
```

## 前置要求

- Java JDK 8 或更高版本
- Android SDK（API 24-34）
- 设置 ANDROID_HOME 环境变量指向 Android SDK 路径

## 如果没有 Android SDK

你需要安装 Android Studio 或者 Android Command Line Tools：
- Android Studio: https://developer.android.com/studio
- Command Line Tools: https://developer.android.com/studio#command-tools

## 常见问题

### SDK 路径错误
编辑 `local.properties` 文件，设置正确的 SDK 路径：
```
sdk.dir=C\:\Users\YOUR_USERNAME\AppData\Local\Android\Sdk
```

### Gradle 下载慢
可以配置国内镜像源，编辑 `build.gradle` 文件中的 repositories 部分。

## 安装到设备

构建完成后，将 APK 传输到 Android 设备：
1. 在设备上启用"未知来源"安装
2. 传输 APK 文件
3. 点击安装

## 项目特性

✅ 显示广东省21个城市的天气信息
✅ 包含温度、体感温度、风力、紫外线、湿度、气压
✅ 背景图片每2秒自动切换
✅ Material Design UI 设计
✅ 输出 APK 名称：weatherGD321.apk
