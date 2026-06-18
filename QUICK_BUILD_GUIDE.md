# 快速构建指南

## 🚀 最简单的方法：使用 GitHub Actions（推荐）

### 优点
- ✅ 无需在本地安装任何工具
- ✅ 完全免费
- ✅ 自动构建
- ✅ 5-10 分钟完成

### 步骤

1. **创建 GitHub 账号**（如果还没有）
   - 访问 https://github.com/signup

2. **创建新仓库**
   - 点击右上角 "+" > "New repository"
   - 仓库名称：weather-gd
   - 选择 "Public" 或 "Private"
   - 点击 "Create repository"

3. **上传项目**
   
   在项目目录打开 Git Bash 或命令行：
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/你的用户名/weather-gd.git
   git push -u origin main
   ```

4. **等待自动构建**
   - 推送后，GitHub Actions 会自动开始构建
   - 访问仓库页面 > 点击 "Actions" 标签
   - 等待构建完成（约 5-10 分钟）

5. **下载 APK**
   - 构建完成后，点击构建任务
   - 在 "Artifacts" 部分下载 `weatherGD321-apk`
   - 解压即可得到 APK 文件

---

## 💻 本地构建方法

### 方法1：使用提供的自动化脚本

#### Windows:
双击运行 `build.bat`

#### Linux/Mac/Git Bash:
```bash
./build.sh
```

脚本会自动检查环境并给出详细的安装指导。

---

### 方法2：手动安装工具构建

#### 第1步：安装 Java JDK

**下载安装：**
- 访问 https://adoptium.net/
- 下载 JDK 17 (推荐) 或 JDK 11
- 安装后设置环境变量：
  ```
  JAVA_HOME = C:\Program Files\Eclipse Adoptium\jdk-17.x.x
  ```
- 将 `%JAVA_HOME%\bin` 添加到 Path

**验证：**
```bash
java -version
```

#### 第2步：安装 Android SDK 命令行工具

**下载：**
- 访问 https://developer.android.com/studio#command-tools
- Windows: commandlinetools-win-xxx_latest.zip
- 下载链接：https://dl.google.com/android/repository/commandlinetools-win-9477386_latest.zip

**安装：**
1. 解压到 `C:\Android\cmdline-tools\latest\`
   （确保路径包含 latest 目录）

2. 设置环境变量：
   ```
   ANDROID_HOME = C:\Android
   ```
   
3. 添加到 Path：
   ```
   %ANDROID_HOME%\cmdline-tools\latest\bin
   %ANDROID_HOME%\platform-tools
   ```

4. 打开新的命令提示符，安装必需组件：
   ```bash
   sdkmanager --licenses
   sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
   ```

5. 更新项目的 `local.properties`：
   ```
   sdk.dir=C:\\Android
   ```

**验证：**
```bash
sdkmanager --list
```

#### 第3步：构建 APK

进入项目目录：
```bash
cd D:\Ai_coding\myaps\weather
```

构建：
```bash
gradlew.bat assembleRelease
```

APK 输出位置：
```
app\build\outputs\apk\release\weatherGD321.apk
```

---

## 📦 方法对比

| 方法 | 难度 | 时间 | 本地占用 | 推荐指数 |
|------|------|------|----------|----------|
| GitHub Actions | ⭐ | 10分钟 | 0 MB | ⭐⭐⭐⭐⭐ |
| 自动化脚本 | ⭐⭐ | 30分钟 | ~2 GB | ⭐⭐⭐⭐ |
| 手动安装 | ⭐⭐⭐ | 30分钟 | ~2 GB | ⭐⭐⭐ |
| Android Studio | ⭐ | 1小时 | ~4 GB | ⭐⭐⭐⭐ |

---

## 🆘 常见问题

### Q: Java 命令找不到？
**A:** 确保：
1. 已安装 JDK（不是 JRE）
2. 设置了 JAVA_HOME 环境变量
3. 将 `%JAVA_HOME%\bin` 添加到 Path
4. 重启命令行窗口

### Q: SDK 许可证错误？
**A:** 运行：
```bash
sdkmanager --licenses
```
然后输入 `y` 接受所有许可证。

### Q: Gradle 下载慢？
**A:** 可以配置国内镜像，编辑 `build.gradle`，在 repositories 中添加：
```gradle
maven { url 'https://maven.aliyun.com/repository/public/' }
maven { url 'https://maven.aliyun.com/repository/google/' }
```

### Q: 构建失败，提示找不到 SDK？
**A:** 检查 `local.properties` 文件，确保路径正确：
```
sdk.dir=C:\\Android
```
注意使用双反斜杠。

---

## 📝 所需文件清单

项目已包含以下构建相关文件：

- ✅ `build.bat` - Windows 自动构建脚本
- ✅ `build.sh` - Linux/Mac 自动构建脚本
- ✅ `.github/workflows/build.yml` - GitHub Actions 配置
- ✅ `gradlew.bat` - Gradle 包装器（Windows）
- ✅ `BUILD_WITHOUT_STUDIO.md` - 详细构建文档
- ✅ `QUICK_BUILD_GUIDE.md` - 本文件

---

## 🎯 推荐方案

**如果你有 GitHub 账号** → 使用 GitHub Actions（最简单）

**如果你想本地构建** → 使用 `build.bat` 脚本（会给出详细指导）

**如果你经常开发** → 安装 Android Studio（一劳永逸）
