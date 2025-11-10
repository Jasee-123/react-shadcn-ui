# 🚀 NPM 发布流程 - 逐步指南

## 当前位置
```
/Users/jasee/Desktop/react-shadcn-ui
```

---

## 📋 发布前检查清单

### ✅ 已完成
- [x] 项目结构创建完成
- [x] 所有组件已创建
- [x] 配置文件已就绪
- [x] Git 提交完成

### ⏳ 待完成
- [ ] 安装依赖
- [ ] 构建项目
- [ ] 测试构建产物
- [ ] 登录 NPM
- [ ] 发布到 NPM
- [ ] 验证发布

---

## 🎯 发布步骤（请按顺序执行）

### 步骤 1: 安装依赖

```bash
cd /Users/jasee/Desktop/react-shadcn-ui
pnpm install
```

**预期结果**：
- 安装所有依赖包
- 生成 `node_modules` 目录
- 生成 `pnpm-lock.yaml` 文件

**如果遇到错误**：
- 确保已安装 pnpm：`npm install -g pnpm`
- 或使用 npm：`npm install`

---

### 步骤 2: 构建项目

```bash
pnpm build
```

**预期结果**：
- 生成 `dist/` 目录
- 包含以下文件：
  - `dist/index.js` (CommonJS)
  - `dist/index.mjs` (ES Module)
  - `dist/index.d.ts` (TypeScript 类型定义)

**验证构建**：
```bash
ls -la dist/
```

应该看到类似这样的输出：
```
dist/
├── index.js
├── index.js.map
├── index.mjs
├── index.mjs.map
└── index.d.ts
```

---

### 步骤 3: 检查 package.json

```bash
cat package.json | grep -E '"name"|"version"'
```

**当前配置**：
- 包名：`react-shadcn-ui`
- 版本：`1.0.0`

**⚠️ 重要提示**：
这个包名可能已被占用。我们先检查一下。

```bash
npm view react-shadcn-ui
```

**如果提示 "404 Not Found"**：
- ✅ 包名可用，可以继续

**如果显示包信息**：
- ❌ 包名已被占用
- 需要修改 `package.json` 中的 `name` 字段
- 建议改为：`@你的npm用户名/react-shadcn-ui`

---

### 步骤 4: 登录 NPM

```bash
npm login
```

**会提示输入**：
1. Username: 你的 NPM 用户名
2. Password: 你的 NPM 密码
3. Email: 你的邮箱
4. OTP (如果开启了两步验证): 6位验证码

**如果没有 NPM 账号**：
1. 访问：https://www.npmjs.com/signup
2. 注册账号
3. 验证邮箱
4. 然后执行 `npm login`

**验证登录**：
```bash
npm whoami
```

应该显示你的用户名。

---

### 步骤 5: 测试打包（可选但推荐）

```bash
npm pack
```

**预期结果**：
- 生成 `react-shadcn-ui-1.0.0.tgz` 文件

**检查包内容**：
```bash
tar -tzf react-shadcn-ui-1.0.0.tgz | head -20
```

**应该包含**：
- package/dist/
- package/src/styles/
- package/README.md
- package/LICENSE
- package/package.json

**如果一切正常，删除测试包**：
```bash
rm react-shadcn-ui-1.0.0.tgz
```

---

### 步骤 6: 发布到 NPM

**方法 A: 使用自动脚本（推荐）**

```bash
./scripts/publish.sh
```

脚本会自动：
1. ✅ 检查 npm 登录状态
2. ✅ 清理并重新构建
3. ✅ 运行类型检查
4. ✅ 运行格式检查
5. ✅ 执行 dry-run
6. ✅ 询问确认后发布

**方法 B: 手动发布**

```bash
npm publish --access public
```

**注意**：
- 如果是 scoped package (`@username/package`)，必须加 `--access public`
- 如果是普通包名，可以省略

---

### 步骤 7: 验证发布

**等待 1-2 分钟后，检查包是否发布成功**：

```bash
npm view react-shadcn-ui
```

**或访问 NPM 官网**：
```
https://www.npmjs.com/package/react-shadcn-ui
```

**应该看到**：
- 包名、版本、描述
- 最近发布时间
- README 内容
- 依赖列表

---

## 🎉 发布成功后

### 测试安装

在另一个测试项目中：

```bash
mkdir ~/Desktop/test-install
cd ~/Desktop/test-install
npm init -y
npm install react-shadcn-ui react react-dom
```

### 创建测试文件

```bash
cat > test.tsx << 'EOF'
import { Button, Card } from 'react-shadcn-ui'

console.log('react-shadcn-ui installed successfully!')
console.log('Button:', Button)
console.log('Card:', Card)
EOF
```

---

## 🆘 常见问题

### Q1: 发布时提示 "You do not have permission"

**原因**：未登录或包名已存在

**解决**：
```bash
npm whoami  # 检查登录状态
npm login   # 重新登录
```

### Q2: 发布时提示 "Package name already exists"

**解决**：修改包名

```bash
# 编辑 package.json，修改 name 字段
# 从：react-shadcn-ui
# 改为：@你的用户名/react-shadcn-ui

# 然后重新发布
npm publish --access public
```

### Q3: 构建失败

**检查**：
```bash
# 查看错误信息
pnpm build

# 检查 TypeScript 配置
pnpm type-check

# 清理后重试
rm -rf dist node_modules
pnpm install
pnpm build
```

### Q4: npm login 失败

**可能原因**：
- 密码错误
- 需要邮箱验证
- 网络问题

**解决**：
1. 重置密码：https://www.npmjs.com/forgot
2. 检查邮箱验证状态
3. 使用 NPM token 登录（高级）

---

## 📝 发布后的更新流程

### 更新版本并发布

```bash
# 1. 修改代码
# 2. 更新版本号
npm version patch  # 1.0.0 -> 1.0.1 (bug 修复)
# 或
npm version minor  # 1.0.0 -> 1.1.0 (新功能)
# 或
npm version major  # 1.0.0 -> 2.0.0 (破坏性更新)

# 3. 构建
pnpm build

# 4. 发布
npm publish
```

---

## ✅ 完成！

发布成功后，你就可以：

1. **在任何项目中使用**：
   ```bash
   npm install react-shadcn-ui
   ```

2. **在 Web3ToolsDemo 中使用**：
   ```bash
   cd ~/Desktop/web3ToolsDemo
   pnpm add react-shadcn-ui
   ```

3. **分享给其他人**：
   ```
   https://www.npmjs.com/package/react-shadcn-ui
   ```

---

## 🎯 现在开始执行

**从步骤 1 开始**，按顺序执行每个命令。

有任何问题随时告诉我！
