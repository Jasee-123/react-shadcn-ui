# 如何在 Web3ToolsDemo 中使用 react-shadcn-ui

本指南说明如何在您的 `Web3ToolsDemo` 项目中使用新创建的 `react-shadcn-ui` 组件库。

## 方案 1: 本地开发时使用（推荐用于开发）

### 1. 构建 react-shadcn-ui 包

```bash
cd ~/Desktop/react-shadcn-ui
pnpm install
pnpm build
```

### 2. 链接到本地

```bash
# 在 react-shadcn-ui 目录
pnpm link --global

# 在 Web3ToolsDemo 项目中
cd ~/Desktop/web3ToolsDemo
pnpm link --global react-shadcn-ui
```

### 3. 在 Web3ToolsDemo 中使用

```tsx
// 在任何组件中
import { Button, Card, Input } from 'react-shadcn-ui'
import 'react-shadcn-ui/styles'

export default function MyComponent() {
  return (
    <Card className="p-6">
      <Input placeholder="Enter text" />
      <Button>Submit</Button>
    </Card>
  )
}
```

### 4. 监听变化（开发模式）

在 `react-shadcn-ui` 目录运行：

```bash
pnpm dev
```

这样当你修改组件时，会自动重新构建。

---

## 方案 2: 发布到 NPM 后使用（推荐用于生产）

### 1. 发布 react-shadcn-ui 到 NPM

```bash
cd ~/Desktop/react-shadcn-ui

# 登录 npm
npm login

# 发布
./scripts/publish.sh
```

### 2. 在 Web3ToolsDemo 中安装

```bash
cd ~/Desktop/web3ToolsDemo
pnpm add react-shadcn-ui
```

### 3. 使用组件

与方案 1 相同，导入和使用组件。

---

## 方案 3: 使用 npm pack 本地测试（推荐用于测试）

### 1. 打包 react-shadcn-ui

```bash
cd ~/Desktop/react-shadcn-ui
pnpm build
npm pack
# 会生成 react-shadcn-ui-1.0.0.tgz
```

### 2. 在 Web3ToolsDemo 中安装

```bash
cd ~/Desktop/web3ToolsDemo
pnpm add ~/Desktop/react-shadcn-ui/react-shadcn-ui-1.0.0.tgz
```

---

## 在 Web3ToolsDemo 各应用中使用

### main-portal

```tsx
// apps/main-portal/src/app/page.tsx
import { ThemeProvider, Button, Card } from 'react-shadcn-ui'
import 'react-shadcn-ui/styles'

export default function Home() {
  return (
    <ThemeProvider>
      <div className="p-8">
        <Card className="p-6">
          <h1 className="text-2xl font-bold mb-4">Main Portal</h1>
          <Button>Get Started</Button>
        </Card>
      </div>
    </ThemeProvider>
  )
}
```

### app-payroll

```tsx
// apps/app-payroll/src/pages/dashboard.tsx
import { Button, Input, Select } from 'react-shadcn-ui'

export default function Dashboard() {
  return (
    <div className="space-y-4">
      <Input placeholder="Search employees" />
      <Select>
        <SelectTrigger>
          <SelectValue placeholder="Select department" />
        </SelectTrigger>
        <SelectContent>
          <SelectItem value="hr">HR</SelectItem>
          <SelectItem value="dev">Development</SelectItem>
        </SelectContent>
      </Select>
      <Button>Apply Filter</Button>
    </div>
  )
}
```

### app-airdrop

```tsx
// apps/app-airdrop/src/components/AirdropForm.tsx
import { Input, Button, Label, Card } from 'react-shadcn-ui'

export function AirdropForm() {
  return (
    <Card className="p-6">
      <div className="space-y-4">
        <div>
          <Label htmlFor="address">Wallet Address</Label>
          <Input id="address" placeholder="0x..." />
        </div>
        <div>
          <Label htmlFor="amount">Amount</Label>
          <Input id="amount" type="number" placeholder="100" />
        </div>
        <Button className="w-full">Send Airdrop</Button>
      </div>
    </Card>
  )
}
```

---

## 二次开发和自定义

### 方式 1: 扩展现有组件

```tsx
// apps/main-portal/src/components/CustomButton.tsx
import { Button, type ButtonProps } from 'react-shadcn-ui'
import { Loader2 } from 'lucide-react'

interface CustomButtonProps extends ButtonProps {
  isLoading?: boolean
}

export function CustomButton({
  isLoading,
  children,
  ...props
}: CustomButtonProps) {
  return (
    <Button {...props} disabled={isLoading || props.disabled}>
      {isLoading && <Loader2 className="mr-2 h-4 w-4 animate-spin" />}
      {children}
    </Button>
  )
}

// 使用
<CustomButton isLoading={true}>Loading...</CustomButton>
```

### 方式 2: 组合多个组件

```tsx
// apps/main-portal/src/components/UserCard.tsx
import {
  Card,
  CardHeader,
  CardTitle,
  CardContent,
  Avatar,
  AvatarImage,
  AvatarFallback,
  Badge
} from 'react-shadcn-ui'

interface UserCardProps {
  name: string
  email: string
  role: string
  avatar?: string
}

export function UserCard({ name, email, role, avatar }: UserCardProps) {
  return (
    <Card>
      <CardHeader>
        <div className="flex items-center space-x-4">
          <Avatar>
            <AvatarImage src={avatar} />
            <AvatarFallback>{name[0]}</AvatarFallback>
          </Avatar>
          <div>
            <CardTitle>{name}</CardTitle>
            <p className="text-sm text-muted-foreground">{email}</p>
          </div>
        </div>
      </CardHeader>
      <CardContent>
        <Badge>{role}</Badge>
      </CardContent>
    </Card>
  )
}
```

### 方式 3: 自定义样式

```tsx
import { Button, cn } from 'react-shadcn-ui'

// 使用 cn 工具函数合并类名
<Button
  className={cn(
    "bg-gradient-to-r from-purple-500 to-pink-500",
    "hover:from-purple-600 hover:to-pink-600",
    "text-white font-bold"
  )}
>
  Gradient Button
</Button>

// 或使用 Tailwind 类名直接覆盖
<Button className="bg-blue-500 hover:bg-blue-600">
  Custom Blue Button
</Button>
```

### 方式 4: 修改主题颜色

在 Web3ToolsDemo 的全局 CSS 中：

```css
/* apps/main-portal/src/app/globals.css */
@import 'tailwindcss';
@import 'react-shadcn-ui/styles';

@theme {
  /* 自定义主题颜色 */
  --color-primary: #7c3aed;
  --color-primary-foreground: #ffffff;
  --color-secondary: #f3f4f6;
  --color-accent: #8b5cf6;

  /* 自定义圆角 */
  --radius: 0.75rem;
}

.dark {
  --color-primary: #a78bfa;
  --color-background: #0f172a;
  --color-foreground: #f8fafc;
}
```

---

## 完整示例：创建自定义的 Web3 连接按钮

```tsx
// apps/main-portal/src/components/ConnectWalletButton.tsx
import { useState } from 'react'
import { Button, type ButtonProps, cn } from 'react-shadcn-ui'
import { Wallet, Loader2 } from 'lucide-react'

interface ConnectWalletButtonProps extends Omit<ButtonProps, 'onClick'> {
  onConnect?: (address: string) => void
}

export function ConnectWalletButton({
  onConnect,
  className,
  ...props
}: ConnectWalletButtonProps) {
  const [isConnecting, setIsConnecting] = useState(false)
  const [address, setAddress] = useState<string | null>(null)

  const handleConnect = async () => {
    setIsConnecting(true)
    try {
      // 模拟连接钱包
      await new Promise(resolve => setTimeout(resolve, 1000))
      const mockAddress = '0x1234...5678'
      setAddress(mockAddress)
      onConnect?.(mockAddress)
    } finally {
      setIsConnecting(false)
    }
  }

  if (address) {
    return (
      <Button
        variant="outline"
        className={className}
        {...props}
      >
        <Wallet className="mr-2 h-4 w-4" />
        {address}
      </Button>
    )
  }

  return (
    <Button
      onClick={handleConnect}
      disabled={isConnecting}
      className={cn("bg-gradient-to-r from-purple-600 to-blue-600", className)}
      {...props}
    >
      {isConnecting && <Loader2 className="mr-2 h-4 w-4 animate-spin" />}
      {isConnecting ? 'Connecting...' : 'Connect Wallet'}
    </Button>
  )
}

// 使用
import { ConnectWalletButton } from '@/components/ConnectWalletButton'

<ConnectWalletButton
  onConnect={(address) => console.log('Connected:', address)}
  className="w-full"
/>
```

---

## 在 Monorepo 中共享自定义组件

如果您想在 Web3ToolsDemo 的多个应用间共享自定义组件：

### 1. 创建共享组件包

```bash
# 在 Web3ToolsDemo 中
mkdir -p packages/shared/web3-ui/src/components
```

### 2. 创建自定义组件

```tsx
// packages/shared/web3-ui/src/components/ConnectWalletButton.tsx
import { Button } from 'react-shadcn-ui'
// ... 上面的 ConnectWalletButton 代码

export { ConnectWalletButton }
```

### 3. 在各应用中使用

```tsx
// apps/main-portal/src/app/page.tsx
import { ConnectWalletButton } from '@web3tools/web3-ui'
```

---

## 持续开发工作流

### 开发时同时监听两个项目

终端 1 - react-shadcn-ui:
```bash
cd ~/Desktop/react-shadcn-ui
pnpm dev  # 监听组件变化
```

终端 2 - Web3ToolsDemo:
```bash
cd ~/Desktop/web3ToolsDemo
pnpm dev  # 运行你的应用
```

当你修改 `react-shadcn-ui` 的组件时，它会自动重新构建，Web3ToolsDemo 会自动热重载。

---

## 故障排查

### 问题 1: 样式不生效

确保在全局 CSS 中导入了样式：

```css
@import 'react-shadcn-ui/styles';
```

### 问题 2: TypeScript 类型错误

确保安装了类型定义：

```bash
pnpm add -D @types/react @types/react-dom
```

### 问题 3: pnpm link 不工作

尝试删除链接并重新创建：

```bash
pnpm unlink --global react-shadcn-ui
cd ~/Desktop/react-shadcn-ui
pnpm link --global
```

---

## 总结

推荐的工作流程：

1. **开发阶段**: 使用 `pnpm link` + `pnpm dev`
2. **测试阶段**: 使用 `npm pack` 安装本地包
3. **生产阶段**: 发布到 NPM 并使用 `pnpm add`

这样您就可以：
- ✅ 独立开发和维护组件库
- ✅ 在 Web3ToolsDemo 中使用这些组件
- ✅ 进行二次开发和自定义
- ✅ 在多个应用间共享组件
- ✅ 保持版本控制和更新

有任何问题，请参考 `react-shadcn-ui` 的 README.md 和 QUICKSTART.md！
