# 使用 GitHub Actions 在线构建（最简单）

## 🌟 优点

- ✅ **无需安装任何工具**
- ✅ **完全免费**
- ✅ **5-10 分钟自动构建**
- ✅ **不占用本地空间**
- ✅ **随时随地下载 APK**

## 📝 步骤

### 1. 创建 GitHub 账号

如果还没有账号：
- 访问 https://github.com/signup
- 填写邮箱、密码、用户名
- 验证邮箱

### 2. 安装 Git（如果还没有）

- 下载：https://git-scm.com/download/win
- 安装时使用默认选项

### 3. 上传项目到 GitHub

打开 Git Bash（或命令提示符），进入项目目录：

```bash
cd D:/Ai_coding/myaps/weather

# 初始化 Git 仓库
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: Weather GD app"

# 创建 main 分支
git branch -M main
```

### 4. 在 GitHub 上创建仓库

1. 访问 https://github.com/new
2. 填写：
   - Repository name: `weather-gd`
   - Description: `广东天气 Android 应用`
   - 选择 Public（公开）或 Private（私有）
3. **不要**勾选 "Add a README file"
4. 点击 "Create repository"

### 5. 推送代码

复制 GitHub 显示的命令，或使用：

```bash
# 替换 YOUR_USERNAME 为你的 GitHub 用户名
git remote add origin https://github.com/YOUR_USERNAME/weather-gd.git

# 推送代码
git push -u origin main
```

如果需要登录：
- 用户名：你的 GitHub 用户名
- 密码：使用 Personal Access Token（不是密码）
  - 创建 Token：https://github.com/settings/tokens
  - 选择 "Generate new token (classic)"
  - 勾选 "repo" 权限
  - 复制生成的 token

### 6. 等待自动构建

1. 推送后，访问你的仓库页面
2. 点击顶部的 "Actions" 标签
3. 你会看到一个正在运行的 workflow
4. 等待约 5-10 分钟

### 7. 下载 APK

构建完成后：
1. 点击完成的 workflow 任务
2. 向下滚动到 "Artifacts" 部分
3. 点击下载 `weatherGD321-apk`
4. 解压 zip 文件，得到 `weatherGD321.apk`

## 🎉 完成！

现在你有了 APK 文件，可以：
1. 传输到 Android 手机
2. 启用"未知来源"安装
3. 安装并运行

## 🔄 更新代码后重新构建

如果你修改了代码：

```bash
git add .
git commit -m "Update: 描述你的修改"
git push
```

GitHub Actions 会自动重新构建。

## 📱 查看构建状态

在仓库的 README.md 中添加徽章：

```markdown
![Build Status](https://github.com/YOUR_USERNAME/weather-gd/workflows/Android%20CI%20-%20Build%20APK/badge.svg)
```

## 💡 提示

- **构建历史**：Actions 标签可以查看所有构建记录
- **Artifacts 保留时间**：90 天（免费账号）
- **并发构建**：免费账号可以同时运行多个构建
- **私有仓库**：也可以使用 Actions（有分钟数限制，但足够用）

## 🆘 常见问题

### Q: 推送失败？
A: 检查：
1. 远程地址是否正确：`git remote -v`
2. 是否使用了 Personal Access Token（不是密码）
3. Token 是否有 repo 权限

### Q: Actions 没有运行？
A: 确保：
1. `.github/workflows/build.yml` 文件存在
2. 推送到了 main 或 master 分支
3. 在 Settings > Actions 中启用了 Actions

### Q: 构建失败？
A: 点击失败的任务，查看日志找到错误原因。常见原因：
- Gradle 配置问题（已在项目中修复）
- 依赖下载失败（重新运行通常能解决）

## 📊 构建时间对比

| 方法 | 首次 | 后续 | 占用空间 |
|------|------|------|----------|
| 本地构建 | 30分钟 | 2分钟 | ~2GB |
| GitHub Actions | 10分钟 | 10分钟 | 0 |

对于偶尔构建的项目，GitHub Actions 是最佳选择！
