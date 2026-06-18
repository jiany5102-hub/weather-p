#!/bin/bash
# 自动化构建脚本（Linux/Mac/Git Bash on Windows）

echo "==================================="
echo "  广东天气 APK 自动构建脚本"
echo "==================================="
echo ""

# 检查 Java
echo "检查 Java JDK..."
if ! command -v java &> /dev/null; then
    echo "❌ 错误：未找到 Java JDK"
    echo "请先安装 Java JDK 8 或更高版本"
    echo "下载地址：https://adoptium.net/"
    exit 1
fi

echo "✅ Java 版本："
java -version
echo ""

# 检查 Android SDK
echo "检查 Android SDK..."
if [ -z "$ANDROID_HOME" ] && [ ! -f "local.properties" ]; then
    echo "❌ 错误：未找到 Android SDK"
    echo "请设置 ANDROID_HOME 环境变量或配置 local.properties 文件"
    echo ""
    echo "快速解决方案："
    echo "1. 下载 Android Command Line Tools："
    echo "   https://developer.android.com/studio#command-tools"
    echo ""
    echo "2. 解压到某个目录，例如 C:\\Android"
    echo ""
    echo "3. 运行以下命令安装必需组件："
    echo "   sdkmanager --licenses"
    echo "   sdkmanager \"platform-tools\" \"platforms;android-34\" \"build-tools;34.0.0\""
    echo ""
    echo "4. 创建 local.properties 文件："
    echo "   echo 'sdk.dir=C:\\\\Android' > local.properties"
    exit 1
fi

if [ -f "local.properties" ]; then
    SDK_PATH=$(grep "sdk.dir" local.properties | cut -d'=' -f2)
    echo "✅ SDK 路径（从 local.properties）: $SDK_PATH"
else
    echo "✅ ANDROID_HOME: $ANDROID_HOME"
fi
echo ""

# 给予执行权限
echo "设置 Gradle 权限..."
chmod +x gradlew 2>/dev/null || echo "注意：在 Windows 上可以忽略权限警告"
echo ""

# 清理之前的构建
echo "清理之前的构建..."
./gradlew clean 2>/dev/null || gradlew.bat clean
echo ""

# 构建 APK
echo "开始构建 APK..."
echo "这可能需要几分钟时间，首次构建会下载依赖..."
echo ""

if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
    # Windows
    ./gradlew.bat assembleRelease
else
    # Linux/Mac
    ./gradlew assembleRelease
fi

# 检查构建结果
if [ -f "app/build/outputs/apk/release/weatherGD321.apk" ]; then
    echo ""
    echo "==================================="
    echo "✅ 构建成功！"
    echo "==================================="
    echo ""
    echo "APK 位置："
    echo "$(pwd)/app/build/outputs/apk/release/weatherGD321.apk"
    echo ""
    ls -lh app/build/outputs/apk/release/weatherGD321.apk
    echo ""
    echo "你可以将这个 APK 传输到 Android 设备进行安装"
else
    echo ""
    echo "==================================="
    echo "❌ 构建失败"
    echo "==================================="
    echo ""
    echo "请检查上面的错误信息"
    exit 1
fi
