# 不使用 Android Studio 构建 APK 的方法

## 当前系统状态
- ❌ Android SDK 未安装
- ❌ Java JDK 未安装
- ✅ 项目代码已完成

## 方法1：安装命令行工具构建（推荐）

### 步骤1：安装 Java JDK

#### Windows 下载安装：
1. 下载 OpenJDK 8 或更高版本：
   - 推荐：https://adoptium.net/
   - 或者：https://www.oracle.com/java/technologies/downloads/

2. 安装后设置环境变量：
   ```
   JAVA_HOME = C:\Program Files\Eclipse Adoptium\jdk-17.0.x
   Path 添加：%JAVA_HOME%\bin
   ```

3. 验证安装：
   ```bash
   java -version
   ```

### 步骤2：安装 Android SDK 命令行工具

#### 方法 A：仅安装命令行工具（轻量级，推荐）

1. 下载 Android Command Line Tools：
   https://developer.android.com/studio#command-tools
   
   直接下载链接（Windows）：
   https://dl.google.com/android/repository/commandlinetools-win-9477386_latest.zip

2. 解压到指定目录，例如：
   ```
   C:\Android\cmdline-tools\
   ```

3. 创建正确的目录结构：
   ```
   C:\Android\cmdline-tools\latest\
   ```
   将解压的 bin、lib 等文件夹移动到 latest 目录下

4. 设置环境变量：
   ```
   ANDROID_HOME = C:\Android
   Path 添加：
   %ANDROID_HOME%\cmdline-tools\latest\bin
   %ANDROID_HOME%\platform-tools
   ```

5. 安装必需的 SDK 组件：
   ```bash
   # 接受许可证
   sdkmanager --licenses
   
   # 安装必需组件
   sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
   ```

6. 更新项目的 local.properties：
   ```
   sdk.dir=C\:\\Android
   ```

#### 方法 B：安装完整 Android Studio（较大，约 1GB+）

如果你以后可能需要调试或开发，可以直接安装完整版：
https://developer.android.com/studio

安装后 SDK 会自动配置到：
```
C:\Users\M\AppData\Local\Android\Sdk
```

### 步骤3：构建 APK

进入项目目录，运行：

```bash
# Windows
gradlew.bat assembleRelease

# 或者如果上面不行，使用：
.\gradlew.bat assembleRelease
```

构建成功后，APK 位置：
```
app\build\outputs\apk\release\weatherGD321.apk
```

## 方法2：使用在线构建服务（无需本地安装）

### 选项 A：GitHub Actions（免费）

1. 将项目上传到 GitHub
2. 创建 `.github/workflows/build.yml`：

```yaml
name: Android Build

on:
  push:
    branches: [ main ]
  workflow_dispatch:

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Set up JDK 17
        uses: actions/setup-java@v3
        with:
          java-version: '17'
          distribution: 'temurin'
          
      - name: Grant execute permission for gradlew
        run: chmod +x gradlew
        
      - name: Build APK
        run: ./gradlew assembleRelease
        
      - name: Upload APK
        uses: actions/upload-artifact@v3
        with:
          name: weatherGD321
          path: app/build/outputs/apk/release/weatherGD321.apk
```

3. 推送代码后，在 GitHub Actions 中下载构建好的 APK

### 选项 B：使用 Appetize.io 或类似服务

这些服务提供在线 Android 构建和测试。

## 方法3：使用 Docker 构建（适合有 Docker 的情况）

创建 `Dockerfile`：

```dockerfile
FROM openjdk:17-jdk-slim

# 安装 Android SDK
ENV ANDROID_SDK_ROOT=/opt/android-sdk
RUN mkdir -p ${ANDROID_SDK_ROOT}/cmdline-tools && \
    cd ${ANDROID_SDK_ROOT}/cmdline-tools && \
    wget https://dl.google.com/android/repository/commandlinetools-linux-9477386_latest.zip && \
    unzip commandlinetools-linux-9477386_latest.zip -d latest && \
    rm commandlinetools-linux-9477386_latest.zip

ENV PATH=${PATH}:${ANDROID_SDK_ROOT}/cmdline-tools/latest/bin:${ANDROID_SDK_ROOT}/platform-tools

# 接受许可并安装组件
RUN yes | sdkmanager --licenses && \
    sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"

WORKDIR /app
COPY . .

RUN chmod +x gradlew && ./gradlew assembleRelease

CMD ["cp", "app/build/outputs/apk/release/weatherGD321.apk", "/output/"]
```

构建命令：
```bash
docker build -t android-weather .
docker run -v $(pwd)/output:/output android-weather
```

## 方法4：使用已有的构建服务器或 CI/CD

如果你有访问权限：
- Jenkins
- GitLab CI/CD
- Azure DevOps
- Bitrise
- CircleCI

这些都支持 Android 构建。

## 推荐方案对比

| 方法 | 难度 | 时间 | 空间占用 | 推荐度 |
|------|------|------|----------|--------|
| 命令行工具 | 中 | 30分钟 | ~2GB | ⭐⭐⭐⭐⭐ |
| Android Studio | 易 | 1小时 | ~4GB | ⭐⭐⭐⭐ |
| GitHub Actions | 中 | 15分钟 | 0 | ⭐⭐⭐⭐⭐ |
| Docker | 难 | 1小时 | ~3GB | ⭐⭐⭐ |

## 最简单的方案：GitHub Actions

如果你有 GitHub 账号，这是最简单的方法：

1. 在 GitHub 创建新仓库
2. 上传整个 weather 项目
3. 创建 workflow 文件（上面的 YAML）
4. 推送后自动构建
5. 在 Actions 标签页下载 APK

无需在本地安装任何工具！

## 快速开始指南（命令行工具方案）

```bash
# 1. 下载并安装 JDK
# 从 https://adoptium.net/ 下载安装

# 2. 下载 Android Command Line Tools
# 从 https://developer.android.com/studio#command-tools 下载

# 3. 解压并设置环境变量（Windows PowerShell）
[System.Environment]::SetEnvironmentVariable('ANDROID_HOME', 'C:\Android', 'User')
[System.Environment]::SetEnvironmentVariable('JAVA_HOME', 'C:\Program Files\Eclipse Adoptium\jdk-17.x', 'User')

# 4. 重启终端，安装 SDK 组件
sdkmanager --licenses
sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"

# 5. 进入项目目录
cd D:\Ai_coding\myaps\weather

# 6. 更新 local.properties
echo "sdk.dir=C:\\Android" > local.properties

# 7. 构建
gradlew.bat assembleRelease

# 8. APK 位置
# app\build\outputs\apk\release\weatherGD321.apk
```

## 需要帮助？

如果你选择某个方法但遇到问题，请告诉我你选择的方法，我可以提供更详细的指导。
