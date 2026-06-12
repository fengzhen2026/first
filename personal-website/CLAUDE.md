# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

这是一个使用 Vue 3 + TypeScript + Vite 构建的个人网站项目。网站采用专业的商务风格设计，主色调为科技蓝 (#0284c7)。

## Development Commands

```bash
# 安装依赖
npm install

# 启动开发服务器 (http://localhost:5173/)
npm run dev

# 构建生产版本
npm run build

# 预览生产构建
npm run preview
```

## Project Structure

```
src/
├── main.ts              # 应用入口
├── App.vue              # 根组件，按顺序渲染各区块
├── style.css            # 全局样式，定义 CSS 变量和设计系统
├── components/          # 页面组件
│   ├── Navbar.vue       # 导航栏
│   ├── Hero.vue         # 首屏展示
│   ├── About.vue        # 关于我
│   ├── Skills.vue       # 技能展示
│   ├── Experience.vue   # 工作经历
│   └── Contact.vue      # 联系方式
└── assets/              # 静态资源
```

## Architecture Notes

- **组件组织**: App.vue 作为布局容器，按顺序组合各区块组件，每个组件对应页面上的一个独立区块
- **样式系统**: 使用 CSS 变量定义设计系统，包括颜色 (--primary, --text-primary)、字体 (--font-heading)、阴影 (--shadow-md) 等
- **响应式**: 在 style.css 中定义了移动端适配规则 (max-width: 768px)
- **导航**: Navbar 包含锚点链接，点击可平滑滚动到对应区块（通过 html { scroll-behavior: smooth } 实现）

## Technology Stack

- Vue 3 (Composition API with `<script setup>`)
- TypeScript
- Vite
- 无额外 UI 框架，使用纯 CSS 实现样式
