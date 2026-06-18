# 工具安装和构建完整指南

## 当前系统状态
- ❌ Java JDK 未安装
- ❌ Android SDK 未安装

## 📥 第一步：安装 Java JDK

### 下载和安装

1. **下载 JDK**
   - 访问：https://adoptium.net/temurin/releases/
   - 选择：JDK 17 (推荐) 或 JDK 11
   - 操作系统：Windows
   - 架构：x64
   - 包类型：JDK
   - 点击 .msi 下载

2. **安装**
   - 双击下载的 .msi 文件
   - 按照向导安装（使用默认路径即可）
   - 默认路径通常是：`C:\Program Files\Eclipse Adoptium\jdk-17.x.x\`

3. **设置环境变量**
   
   打开 PowerShell（管理员模式）运行：
   ```powershell
   # 设置 JAVA_HOME
   [System.Environment]::SetEnvironmentVariable('JAVA_HOME', 'C:\Program Files\Eclipse Adoptium\jdk-17.0.10.7-hotspot', 'User')
   
   # 添加到 Path
   $path = [System.Environment]::GetEnvironmentVariable('Path', 'User')
   [System.Environment]::SetEnvironmentVariable('Path', $path + ';%JAVA_HOME%\bin', 'User')
   ```
   
   或者手动设置：
   - 右键"此电脑" > 属性 > 高级系统设置 > 环境变量
   - 新建用户变量：
     - 变量名：JAVA_HOME
     - 变量值：C:\Program Files\Eclipse Adoptium\jdk-17.0.10.7-hotspot
   - 编辑 Path 变量，添加：%JAVA_HOME%\bin

4. **验证安装**
   
   打开**新的**命令提示符窗口：
   ```bash
   java -version
   ```
   
   应该显示类似：
   ```
   openjdk version "17.0.10" 2024-01-16
   ```

## 📥 第二步：安装 Android SDK

### 方法 A：仅安装命令行工具（推荐，约 500MB）

1. **下载 Command Line Tools**
   - 访问：https://developer.android.com/studio#command-tools
   - 向下滚动到 "Command line tools only"
   - 下载 Windows 版本
   - 或直接下载：https://dl.google.com/android/repository/commandlinetools-win-11076708_latest.zip

2. **解压和配置**
   ```bash
   # 创建目录
   mkdir C:\Android\cmdline-tools\latest
   
   # 解压下载的 zip 到 latest 目录
   # 解压后结构应该是：
   # C:\Android\cmdline-tools\latest\bin\
   # C:\Android\cmdline-tools\latest\lib\
   ```

3. **设置环境变量**
   
   PowerShell（管理员）：
   ```powershell
   [System.Environment]::SetEnvironmentVariable('ANDROID_HOME', 'C:\Android', 'User')
   
   $path = [System.Environment]::GetEnvironmentVariable('Path', 'User')
   [System.Environment]::SetEnvironmentVariable('Path', $path + ';%ANDROID_HOME%\cmdline-tools\latest\bin;%ANDROID_HOME%\platform-tools', 'User')
   ```

4. **安装必需的 SDK 组件**
   
   打开**新的**命令提示符：
   ```bash
   # 接受许可证
   sdkmanager --licenses
   # 输入 'y' 接受所有许可证
   
   # 安装必需组件
   sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
   ```

5. **验证安装**
   ```bash
   sdkmanager --list
   ```

### 方法 B：安装完整 Android Studio（约 1GB+）

1. 下载 Android Studio：https://developer.android.com/studio
2. 安装，默认会安装 SDK
3. SDK 位置：`C:\Users\M\AppData\Local\Android\Sdk`

## 🔧 第三步：配置项目

进入项目目录：
```bash
cd D:\Ai_coding\myaps\weather
```

更新 `local.properties` 文件：
```bash
echo sdk.dir=C:\Android > local.properties
```

或者如果使用 Android Studio：
```bash
echo sdk.dir=C:\Users\M\AppData\Local\Android\Sdk > local.properties
```

## 🚀 第四步：构建 APK

### 使用自动化脚本（推荐）

双击运行：
```
build.bat
```

### 手动构建

```bash
# 清理
gradlew.bat clean

# 构建 Release APK
gradlew.bat assembleRelease
```

构建完成后，APK 位置：
```
app\build\outputs\apk\release\weatherGD321.apk
```

## ⚡ 快速安装命令（全自动）

以下是完整的 PowerShell 脚本（管理员模式运行）：

```powershell
# 设置安装目录
$androidHome = "C:\Android"
$jdkVersion = "17.0.10.7"

# 下载 Android Command Line Tools
Write-Host "下载 Android Command Line Tools..."
$cmdlineUrl = "https://dl.google.com/android/repository/commandlinetools-win-11076708_latest.zip"
$cmdlineZip = "$env:TEMP\cmdline-tools.zip"
Invoke-WebRequest -Uri $cmdlineUrl -OutFile $cmdlineZip

# 解压
Write-Host "解压 Android Command Line Tools..."
New-Item -ItemType Directory -Force -Path "$androidHome\cmdline-tools\latest"
Expand-Archive -Path $cmdlineZip -DestinationPath "$androidHome\cmdline-tools\temp"
Move-Item -Path "$androidHome\cmdline-tools\temp\cmdline-tools\*" -Destination "$androidHome\cmdline-tools\latest"
Remove-Item -Path "$androidHome\cmdline-tools\temp" -Recurse
Remove-Item -Path $cmdlineZip

# 设置环境变量
Write-Host "设置环境变量..."
[System.Environment]::SetEnvironmentVariable('ANDROID_HOME', $androidHome, 'User')
$path = [System.Environment]::GetEnvironmentVariable('Path', 'User')
[System.Environment]::SetEnvironmentVariable('Path', "$path;$androidHome\cmdline-tools\latest\bin;$androidHome\platform-tools", 'User')

Write-Host "完成！请重启终端窗口，然后运行："
Write-Host "sdkmanager --licenses"
Write-Host "sdkmanager 'platform-tools' 'platforms;android-34' 'build-tools;34.0.0'"
```

## 🎯 估计时间

- Java JDK 安装：5-10 分钟
- Android SDK 安装：10-15 分钟
- 首次构建（下载依赖）：5-10 分钟
- 后续构建：1-2 分钟

**总计：约 20-35 分钟**

## 💡 提示

1. **所有命令都需要在新的终端窗口中运行**（设置环境变量后）
2. **首次构建会下载 Gradle 和依赖**，需要良好的网络连接
3. **如果下载慢**，可以配置国内镜像（见 BUILD_WITHOUT_STUDIO.md）

## 🆘 遇到问题？

查看详细的故障排除指南：
- `BUILD_WITHOUT_STUDIO.md` - 详细构建说明
- `QUICK_BUILD_GUIDE.md` - 快速指南和常见问题

或者使用 GitHub Actions 在线构建（无需本地安装）！
