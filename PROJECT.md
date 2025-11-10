# react-shadcn-ui 项目说明

## 📁 项目结构

```
react-shadcn-ui/
├── src/
│   ├── components/       # 所有 UI 组件
│   │   ├── alert.tsx
│   │   ├── avatar.tsx
│   │   ├── badge.tsx
│   │   ├── button.tsx
│   │   ├── card.tsx
│   │   ├── checkbox.tsx
│   │   ├── dialog.tsx
│   │   ├── input.tsx
│   │   ├── label.tsx
│   │   ├── select.tsx
│   │   ├── separator.tsx
│   │   ├── switch.tsx
│   │   ├── textarea.tsx
│   │   └── theme-toggle.tsx
│   ├── hooks/           # React Hooks
│   │   └── use-theme.tsx
│   ├── lib/             # 工具函数
│   │   └── utils.ts
│   ├── styles/          # 全局样式
│   │   └── globals.css
│   └── index.tsx        # 主入口文件
├── examples/            # 示例应用
│   ├── App.tsx
│   ├── main.tsx
│   └── index.html
├── scripts/             # 构建和发布脚本
│   └── publish.sh
├── .github/
│   └── workflows/       # GitHub Actions
│       └── publish.yml
├── package.json
├── tsconfig.json
├── tsup.config.ts       # 构建配置
├── vite.config.ts       # Vite 配置
├── postcss.config.js    # PostCSS 配置
├── README.md            # 完整文档
├── QUICKSTART.md        # 快速开始
├── INTEGRATION_GUIDE.md # 集成指南
├── CHANGELOG.md         # 变更日志
└── LICENSE
```

## 🎯 包含的组件

### 表单组件
1. **Button** - 6 种变体，4 种尺寸
2. **Input** - 文本输入框
3. **Textarea** - 多行文本输入
4. **Checkbox** - 复选框
5. **Switch** - 开关
6. **Select** - 下拉选择器
7. **Label** - 表单标签

### 布局组件
8. **Card** - 卡片容器（含 Header, Content, Footer）
9. **Separator** - 分隔线
10. **Alert** - 警告提示（2 种变体）

### 覆盖层组件
11. **Dialog** - 模态对话框

### 显示组件
12. **Avatar** - 头像（含图片和占位符）
13. **Badge** - 徽章标签（4 种变体）

### 主题组件
14. **ThemeToggle** - 暗黑模式切换
15. **ThemeProvider** - 主题上下文

## 🚀 快速命令

### 安装依赖
```bash
pnpm install
```

### 开发模式（监听变化）
```bash
pnpm dev
```

### 构建
```bash
pnpm build
```

### 类型检查
```bash
pnpm type-check
```

### 格式化代码
```bash
pnpm format
```

### 运行示例
```bash
pnpm example
```

### 发布到 NPM
```bash
./scripts/publish.sh
```

## 📦 发布流程

### 方式 1: 使用发布脚本（推荐）

```bash
# 1. 确保已登录 npm
npm login

# 2. 运行发布脚本
./scripts/publish.sh
```

脚本会自动：
- ✅ 检查 npm 登录状态
- ✅ 清理并构建项目
- ✅ 运行类型检查
- ✅ 运行格式检查
- ✅ 执行 dry-run
- ✅ 发布到 npm

### 方式 2: 使用 GitHub Actions

1. 在 GitHub 仓库设置中添加 `NPM_TOKEN` secret
2. 创建并推送 tag:

```bash
git tag v1.0.0
git push origin v1.0.0
```

GitHub Actions 会自动构建和发布。

### 方式 3: 手动发布

```bash
pnpm build
npm publish --access public
```

## 🔧 开发工作流

### 1. 添加新组件

```bash
# 创建组件文件
touch src/components/new-component.tsx
```

```tsx
// src/components/new-component.tsx
import * as React from 'react'
import { cn } from '../lib/utils'

export interface NewComponentProps
  extends React.HTMLAttributes<HTMLDivElement> {
  // 组件 props
}

const NewComponent = React.forwardRef<
  HTMLDivElement,
  NewComponentProps
>(({ className, ...props }, ref) => {
  return (
    <div
      ref={ref}
      className={cn("your-classes", className)}
      {...props}
    />
  )
})
NewComponent.displayName = 'NewComponent'

export { NewComponent }
```

### 2. 导出组件

在 `src/index.tsx` 中添加：

```tsx
export { NewComponent, type NewComponentProps } from './components/new-component'
```

### 3. 更新示例

在 `examples/App.tsx` 中添加示例。

### 4. 更新文档

在 `README.md` 中添加使用说明。

## 🎨 自定义主题

组件使用 CSS 变量进行主题化，可以在项目中覆盖：

```css
@theme {
  --color-primary: #your-color;
  --color-background: #your-color;
  /* ... 其他颜色 */
}
```

## 📚 文档

- **README.md** - 完整的使用文档和 API 说明
- **QUICKSTART.md** - 5分钟快速开始指南
- **INTEGRATION_GUIDE.md** - 如何在 Web3ToolsDemo 中使用
- **CHANGELOG.md** - 版本变更历史

## 🧪 测试

### 本地测试

```bash
# 打包
npm pack

# 在测试项目中安装
npm install /path/to/react-shadcn-ui-1.0.0.tgz
```

### 使用示例应用测试

```bash
pnpm example
```

浏览器打开 `http://localhost:5173` 查看所有组件。

## 🔗 与 Web3ToolsDemo 集成

详见 [INTEGRATION_GUIDE.md](./INTEGRATION_GUIDE.md)

### 快速集成

```bash
# 在 react-shadcn-ui 目录
pnpm link --global

# 在 Web3ToolsDemo 目录
pnpm link --global react-shadcn-ui
```

然后在 Web3ToolsDemo 中：

```tsx
import { Button, Card } from 'react-shadcn-ui'
import 'react-shadcn-ui/styles'
```

## 📄 License

MIT © 2025

## 🙏 致谢

- [Shadcn/UI](https://ui.shadcn.com/)
- [Radix UI](https://www.radix-ui.com/)
- [Tailwind CSS](https://tailwindcss.com/)
- [Lucide Icons](https://lucide.dev/)

---

需要帮助？查看文档或创建 Issue！
