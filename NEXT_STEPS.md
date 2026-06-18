# GitHub 上传步骤

## ✅ 本地准备已完成

Git 仓库已初始化并提交所有文件。

---

## 📤 下一步：上传到 GitHub

### 步骤1：创建 GitHub 仓库

1. **打开浏览器，访问：** https://github.com/new

2. **填写仓库信息：**
   - Repository name: `weather-gd`
   - Description: `广东天气 Android 应用 - Weather GD Android App`
   - 选择：**Public**（公开）
   - **不要勾选** "Add a README file"
   - **不要勾选** "Add .gitignore"
   - **不要勾选** "Choose a license"

3. **点击** "Create repository" 按钮

---

### 步骤2：推送代码到 GitHub

创建仓库后，GitHub 会显示一些命令。**忽略那些命令**，使用以下命令：

```bash
# 进入项目目录（如果还没有）
cd /d/Ai_coding/myaps/weather

# 添加远程仓库（替换 YOUR_USERNAME 为你的 GitHub 用户名）
git remote add origin https://github.com/YOUR_USERNAME/weather-gd.git

# 推送代码
git push -u origin main
```

**示例（假设你的用户名是 zhangsan）：**
```bash
git remote add origin https://github.com/zhangsan/weather-gd.git
git push -u origin main
```

---

### 步骤3：登录认证

推送时会提示登录，有两种方式：

#### 方式A：使用 Personal Access Token（推荐）

1. **创建 Token：**
   - 访问：https://github.com/settings/tokens
   - 点击 "Generate new token (classic)"
   - Note: `Weather GD Project`
   - Expiration: `90 days`
   - 勾选权限：**repo**（包括所有子选项）
   - 点击 "Generate token"
   - **立即复制生成的 token**（只显示一次！）

2. **使用 Token 推送：**
   ```bash
   # 当提示输入密码时，粘贴 token（不是你的 GitHub 密码）
   Username: 你的GitHub用户名
   Password: 粘贴刚才复制的token
   ```

#### 方式B：使用 Git Credential Manager

如果已安装 Git for Windows，会自动弹出登录窗口，输入你的 GitHub 账号和密码即可。

---

### 步骤4：等待自动构建

推送成功后：

1. **访问你的仓库页面：**
   ```
   https://github.com/YOUR_USERNAME/weather-gd
   ```

2. **点击顶部的 "Actions" 标签**

3. **查看构建进度：**
   - 你会看到一个正在运行的 workflow
   - 名称：**Android CI - Build APK**
   - 状态：🟡 黄色圆点（进行中）
   - 等待约 5-10 分钟

4. **构建完成：**
   - 状态变为：✅ 绿色勾号（成功）

---

### 步骤5：下载 APK

构建成功后：

1. **点击完成的 workflow**（绿色勾号的那个）

2. **向下滚动到 "Artifacts" 部分**

3. **点击下载：**
   - 文件名：`weatherGD321-apk`
   - 这是一个 zip 文件

4. **解压 zip 文件：**
   - 得到：`weatherGD321.apk`

5. **传输到 Android 设备并安装**

---

## 🎯 快速命令汇总

假设你的 GitHub 用户名是 `YOUR_USERNAME`，在项目目录运行：

```bash
cd /d/Ai_coding/myaps/weather

# 添加远程仓库（记得替换用户名）
git remote add origin https://github.com/YOUR_USERNAME/weather-gd.git

# 推送代码
git push -u origin main
```

---

## 🆘 常见问题

### Q: 推送时提示 "remote origin already exists"
**A:** 运行以下命令删除旧的远程地址：
```bash
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/weather-gd.git
git push -u origin main
```

### Q: 推送失败，提示认证错误
**A:** 
1. 确保使用 Personal Access Token，不是密码
2. 确保 Token 有 repo 权限
3. 重新生成新的 Token

### Q: GitHub Actions 没有自动运行
**A:**
1. 确保推送到了 main 分支
2. 检查 Settings > Actions > General，确保已启用 Actions
3. 检查 `.github/workflows/build.yml` 文件是否存在

### Q: 构建失败
**A:**
1. 点击失败的 workflow 查看错误日志
2. 大多数情况下，点击 "Re-run all jobs" 重新运行即可
3. 如果持续失败，检查错误信息

---

## ✅ 检查清单

- [x] Git 仓库已初始化
- [x] 所有文件已提交
- [x] 分支已设置为 main
- [x] .gitignore 文件已创建
- [ ] 在 GitHub 创建仓库
- [ ] 添加远程仓库地址
- [ ] 推送代码到 GitHub
- [ ] 等待构建完成
- [ ] 下载 APK

---

## 📞 需要帮助？

如果遇到问题，可以：
1. 查看详细的 `GITHUB_SIGNUP_GUIDE.md`
2. 检查 GitHub Actions 的构建日志
3. 确认所有步骤都按顺序完成

---

**你现在已经完成了本地准备，接下来按照上面的步骤在 GitHub 上创建仓库并推送代码！** 🚀
