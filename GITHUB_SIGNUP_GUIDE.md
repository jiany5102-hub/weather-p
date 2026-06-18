# GitHub 注册和使用指南

## 📝 第一步：访问 GitHub

**请在浏览器中打开：** https://github.com

或者直接访问注册页面：https://github.com/signup

## 🆕 第二步：创建账号

### 注册步骤：

1. **输入邮箱地址**
   - 使用你的常用邮箱
   - 例如：yourname@gmail.com

2. **创建密码**
   - 至少 15 个字符
   - 或至少 8 个字符（包含数字和小写字母）

3. **选择用户名**
   - 这将是你的 GitHub 用户名
   - 例如：zhang-san
   - 只能包含字母、数字和连字符

4. **验证邮箱**
   - GitHub 会发送验证码到你的邮箱
   - 输入验证码完成验证

5. **完成问卷**（可选）
   - 选择免费计划（Free）
   - 跳过其他可选问题

## 🎉 第三步：账号创建完成

注册完成后，你就可以：
- 创建仓库
- 使用 GitHub Actions
- 构建你的 Android APK

## 📤 第四步：上传项目并构建

### 方法 A：使用 Git 命令行（推荐）

1. **在浏览器中创建新仓库**
   - 登录 GitHub
   - 点击右上角 "+" > "New repository"
   - 仓库名称：weather-gd
   - 选择 Public（公开）
   - 不要勾选任何初始化选项
   - 点击 "Create repository"

2. **在本地上传项目**

打开命令提示符或 Git Bash，进入项目目录：

```bash
cd D:/Ai_coding/myaps/weather

# 初始化 Git 仓库
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: Weather GD Android App"

# 添加远程仓库（替换 YOUR_USERNAME 为你的用户名）
git remote add origin https://github.com/YOUR_USERNAME/weather-gd.git

# 推送代码
git push -u origin main
```

如果提示需要登录：
- 用户名：你的 GitHub 用户名
- 密码：使用 Personal Access Token（见下方说明）

3. **创建 Personal Access Token（如果需要）**

- 访问：https://github.com/settings/tokens
- 点击 "Generate new token (classic)"
- Note：填写 "Weather GD Project"
- Expiration：选择 90 days
- 勾选权限：repo（所有子选项）
- 点击 "Generate token"
- **复制生成的 token**（只显示一次！）
- 在 git push 时使用这个 token 作为密码

### 方法 B：使用 GitHub 网页上传（简单但限制较多）

1. 创建新仓库（同上）
2. 将整个 weather 文件夹压缩成 zip
3. 在 GitHub 仓库页面点击 "Add file" > "Upload files"
4. 上传 zip 文件并解压

**注意：** 网页上传可能会丢失某些文件结构，推荐使用方法 A

## 🤖 第五步：自动构建

上传完成后：

1. **检查 GitHub Actions**
   - 在仓库页面点击 "Actions" 标签
   - 你会看到一个正在运行的 workflow
   - 名称：Android CI - Build APK

2. **等待构建完成**（约 5-10 分钟）
   - 构建过程中会显示进度
   - 完成后会显示绿色勾号 ✓

3. **下载 APK**
   - 点击完成的 workflow
   - 向下滚动到 "Artifacts" 部分
   - 点击 "weatherGD321-apk" 下载
   - 解压 zip 文件得到 APK

## 🔄 如果构建失败

1. **点击失败的 workflow** 查看错误日志
2. **常见问题：**
   - Gradle 下载失败：重新运行 workflow
   - 权限问题：确保 Actions 已启用（Settings > Actions）
   - 配置问题：项目已经配置好，应该不会出现

3. **重新运行构建**
   - 点击 "Re-run all jobs"

## 📱 第六步：安装 APK

1. **将 APK 传输到 Android 设备**
   - 通过 USB 数据线
   - 或通过云存储（Google Drive、OneDrive 等）
   - 或通过邮件发送给自己

2. **启用"未知来源"安装**
   - 设置 > 安全 > 未知来源
   - 或在安装时会提示允许

3. **点击 APK 文件安装**

## 🎊 完成！

恭喜！你已经：
- ✅ 创建了 GitHub 账号
- ✅ 上传了项目
- ✅ 自动构建了 APK
- ✅ 获得了 weatherGD321.apk

## 🆘 需要帮助？

### Git 未安装？
下载：https://git-scm.com/download/win
安装时使用默认选项即可。

### 上传失败？
- 检查网络连接
- 确认 GitHub 账号已验证邮箱
- 确认 token 权限正确

### 构建失败？
查看 Actions 标签中的错误日志，或重新运行构建。

## 📚 相关链接

- GitHub 官网：https://github.com
- Git 下载：https://git-scm.com/download/win
- GitHub 文档：https://docs.github.com
- Personal Access Token 设置：https://github.com/settings/tokens

---

**项目已 100% 完成，只需上传并等待自动构建！** 🚀
