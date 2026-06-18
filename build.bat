@echo off
REM 自动化构建脚本（Windows）

echo ===================================
echo   广东天气 APK 自动构建脚本
echo ===================================
echo.

REM 检查 Java
echo 检查 Java JDK...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [X] 错误：未找到 Java JDK
    echo 请先安装 Java JDK 8 或更高版本
    echo 下载地址：https://adoptium.net/
    pause
    exit /b 1
)

echo [√] Java 已安装
java -version
echo.

REM 检查 Android SDK
echo 检查 Android SDK...
if not exist "local.properties" (
    if "%ANDROID_HOME%"=="" (
        echo [X] 错误：未找到 Android SDK
        echo 请设置 ANDROID_HOME 环境变量或配置 local.properties 文件
        echo.
        echo 快速解决方案：
        echo 1. 下载 Android Command Line Tools：
        echo    https://developer.android.com/studio#command-tools
        echo.
        echo 2. 解压到某个目录，例如 C:\Android
        echo.
        echo 3. 打开命令提示符，运行以下命令安装必需组件：
        echo    cd C:\Android\cmdline-tools\latest\bin
        echo    sdkmanager --licenses
        echo    sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
        echo.
        echo 4. 在本项目目录创建 local.properties 文件，内容：
        echo    sdk.dir=C:\\Android
        pause
        exit /b 1
    )
)

if exist "local.properties" (
    echo [√] 找到 local.properties 文件
) else (
    echo [√] 使用 ANDROID_HOME: %ANDROID_HOME%
)
echo.

REM 清理之前的构建
echo 清理之前的构建...
call gradlew.bat clean
echo.

REM 构建 APK
echo 开始构建 APK...
echo 这可能需要几分钟时间，首次构建会下载依赖...
echo.

call gradlew.bat assembleRelease

REM 检查构建结果
if exist "app\build\outputs\apk\release\weatherGD321.apk" (
    echo.
    echo ===================================
    echo [√] 构建成功！
    echo ===================================
    echo.
    echo APK 位置：
    echo %CD%\app\build\outputs\apk\release\weatherGD321.apk
    echo.
    dir app\build\outputs\apk\release\weatherGD321.apk
    echo.
    echo 你可以将这个 APK 传输到 Android 设备进行安装
    echo.
    pause
) else (
    echo.
    echo ===================================
    echo [X] 构建失败
    echo ===================================
    echo.
    echo 请检查上面的错误信息
    echo.
    pause
    exit /b 1
)
