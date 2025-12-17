# Neovim 插件开发学习项目

欢迎来到 Neovim 插件开发的完整学习资源！这个项目专为想要学习 Neovim 插件开发的初学者设计。

## 🎯 项目目标

通过 4 个循序渐进的示例插件和完整的文档，帮助你从零基础成长为能够独立开发 Neovim 插件的开发者。

## 📦 项目内容

### 📁 示例插件

| 插件 | 难度 | 学习时间 | 主要内容 |
|------|------|---------|---------|
| **01-hello-world** | ⭐ | 2-3 天 | 插件基础结构、命令注册、消息显示 |
| **02-text-manipulator** | ⭐⭐ | 4-5 天 | 缓冲区操作、光标控制、文本处理 |
| **03-floating-window** | ⭐⭐⭐ | 5-7 天 | UI 创建、浮动窗口、事件处理 |
| **04-comment-enhancer** | ⭐⭐⭐⭐ | 7-10 天 | 实用插件、文件类型、配置系统 |

### 📚 学习文档

| 文档 | 内容 |
|------|------|
| **README.md** | 项目总览和快速开始 |
| **LEARNING_ROADMAP.md** | 详细的学习路线图 |
| **QUICK_START.md** | 快速入门指南（本文档）|
| **docs/lua-reference.md** | Lua 语言快速参考 |
| **docs/api-reference.md** | Neovim API 快速参考 |

## 🚀 快速开始

### 第一步：验证环境

确保你的 Neovim 版本 >= 0.8.0：

```bash
nvim --version
```

### 第二步：理解项目结构

```
nvim_plugin/
├── README.md                    # 项目主文档
├── LEARNING_ROADMAP.md          # 学习路线图
├── QUICK_START.md               # 快速开始（本文档）
│
├── 01-hello-world/              # 示例 1: Hello World
│   ├── README.md                # 详细教程
│   ├── lua/hello-world/
│   │   └── init.lua            # 主模块
│   └── plugin/
│       └── hello-world.lua     # 自动加载入口
│
├── 02-text-manipulator/         # 示例 2: 文本操作
│   ├── README.md
│   ├── lua/text-manipulator/
│   │   └── init.lua
│   └── plugin/
│       └── text-manipulator.lua
│
├── 03-floating-window/          # 示例 3: 浮动窗口
│   ├── README.md
│   ├── lua/floating-window/
│   │   └── init.lua
│   └── plugin/
│       └── floating-window.lua
│
├── 04-comment-enhancer/         # 示例 4: 注释增强
│   ├── README.md
│   ├── lua/comment-enhancer/
│   │   └── init.lua
│   └── plugin/
│       └── comment-enhancer.lua
│
└── docs/                        # 参考文档
    ├── lua-reference.md         # Lua 速查
    └── api-reference.md         # API 速查
```

### 第三步：运行第一个示例

1. **打开 Neovim**
   ```bash
   nvim
   ```

2. **加载 Hello World 插件**
   ```vim
   :set runtimepath+=w:/project/antigravity/nvim_plugin/01-hello-world
   :lua require('hello-world').setup()
   ```

3. **测试命令**
   ```vim
   :HelloWorld
   :HelloTime
   :HelloVersion
   ```

4. **看到效果了吗？** 🎉 恭喜你运行了第一个插件！

### 第四步：阅读和学习

1. 打开 `01-hello-world/README.md` 阅读详细教程
2. 查看源代码 `01-hello-world/lua/hello-world/init.lua`
3. 完成文档中的实践任务
4. 继续下一个示例

## 📖 推荐学习顺序

### 新手路径（推荐）⭐

**完全按照顺序学习，适合零基础**

```mermaid
graph LR
    A[准备环境] --> B[01-hello-world]
    B --> C[02-text-manipulator]
    C --> D[03-floating-window]
    D --> E[04-comment-enhancer]
    E --> F[创建自己的插件]
```

**时间安排**: 3-4 周

1. **第 1 周**: 
   - 阅读 `LEARNING_ROADMAP.md`
   - 完成示例 1
   - 掌握基础概念

2. **第 2 周**:
   - 完成示例 2
   - 练习缓冲区操作
   - 参考 `docs/api-reference.md`

3. **第 3 周**:
   - 完成示例 3
   - 学习 UI 开发
   - 尝试创建自己的界面

4. **第 4 周**:
   - 完成示例 4
   - 开始构思自己的插件
   - 研究其他插件源码

### 快速路径（有编程经验）⚡

**适合有 Lua 或 Vim 经验的开发者**

1. 快速浏览 `docs/lua-reference.md`
2. 阅读每个示例的 README
3. 直接查看源代码，理解原理
4. 选择感兴趣的部分深入学习

**时间安排**: 1-2 周

### 实战路径（边学边做）💻

**适合喜欢从实践中学习的人**

1. 先确定你想做什么插件
2. 运行所有示例，看看它们的功能
3. 找到最相关的示例深入学习
4. 参考文档和示例开发自己的插件

## 🎓 学习技巧

### 1. 动手实践

**不要只看代码！** 必须：
- ✅ 实际运行每个示例
- ✅ 修改代码看看会发生什么
- ✅ 完成文档中的练习任务
- ✅ 尝试添加新功能

### 2. 理解原理

每学习一个 API，问自己：
- 这个函数做什么？
- 参数是什么意思？
- 返回值是什么？
- 什么时候会用到？

### 3. 查阅文档

遇到不懂的：
1. 查看本项目的参考文档
2. 使用 `:help api-function-name`
3. 搜索 Neovim 官方文档

### 4. 调试技巧

学会使用这些调试方法：

```lua
-- 打印变量
print("Debug:", value)

-- 格式化打印对象
print(vim.inspect(table))

-- 查看所有消息
:messages

-- 重新加载模块
:lua package.loaded['module-name'] = nil
:lua require('module-name').setup()
```

### 5. 做笔记

建议创建一个笔记，记录：
- 你学到的新概念
- 容易混淆的地方
- 有用的代码片段
- 遇到的问题和解决方法

## 📝 每个示例的学习重点

### 示例 1: Hello World

**核心概念**:
- Neovim 如何加载插件 (`lua/` 和 `plugin/` 目录)
- Lua 模块的导入和导出 (`require()` 和 `return`)
- 创建用户命令 (`nvim_create_user_command`)
- 显示消息 (`vim.notify()`)

**学完你应该能**:
- 创建一个基本的插件骨架
- 注册自定义命令
- 理解插件加载流程

**关键文件**:
- `lua/hello-world/init.lua` - 主要逻辑
- `plugin/hello-world.lua` - 自动加载

---

### 示例 2: Text Manipulator

**核心概念**:
- 缓冲区的读取和修改
- 光标位置的获取和设置
- 索引的区别 (0-indexed vs 1-indexed)
- 可视模式下的文本处理

**学完你应该能**:
- 读取任意行的内容
- 修改缓冲区文本
- 处理用户选择的文本
- 实现文本转换功能

**关键 API**:
- `nvim_buf_get_lines()`
- `nvim_buf_set_lines()`
- `nvim_win_get_cursor()`

---

### 示例 3: Floating Window

**核心概念**:
- 浮动窗口的创建
- 窗口布局和定位
- 缓冲区局部按键映射
- 自动命令和事件

**学完你应该能**:
- 创建各种样式的浮动窗口
- 计算窗口位置实现居中
- 处理窗口内的用户交互
- 创建输入框和菜单

**关键 API**:
- `nvim_open_win()`
- `nvim_create_buf()`
- `nvim_create_autocmd()`

---

### 示例 4: Comment Enhancer

**核心概念**:
- 文件类型检测
- 可配置的插件设计
- 配置合并和默认值
- 与系统工具集成

**学完你应该能**:
- 设计可配置的插件
- 处理不同的文件类型
- 创建模板系统
- 开发实用的工作流工具

**关键技术**:
- `vim.bo.filetype`
- `vim.tbl_deep_extend()`
- 字符串模式匹配

## 🛠️ 常用命令速查

### 加载插件

```vim
" 添加到运行时路径
:set runtimepath+=路径/to/插件

" 加载模块
:lua require('模块名').setup()

" 或者合并为一行
:lua vim.opt.runtimepath:append('路径'); require('模块名').setup()
```

### 测试和调试

```vim
" 执行 Lua 代码
:lua print("Hello")

" 查看消息历史
:messages

" 清除消息
:messages clear

" 重新加载模块
:lua package.loaded['模块名'] = nil
:lua require('模块名').setup()
```

### 查看帮助

```vim
" 查看 API 帮助
:help nvim_buf_get_lines

" 查看 Lua 指南
:help lua-guide

" 查看所有 API
:help api
```

## 💡 常见问题

### Q: 我是 Vim/Neovim 新手，能学习这个吗？

A: 可以！但建议先：
1. 完成 `vimtutor` 学习基本操作
2. 使用 Neovim 几周，熟悉基本概念
3. 然后开始学习插件开发

### Q: 我不懂 Lua，需要先学吗？

A: 不需要精通！Neovim 插件使用的 Lua 很简单：
- 先快速浏览 `docs/lua-reference.md`
- 边做边学，遇到不懂的语法再查
- 示例中有详细的中文注释

### Q: 完成所有示例需要多长时间？

A: 取决于你的经验和投入时间：
- 完全新手：3-4 周（每天 1-2 小时）
- 有编程经验：1-2 周
- 有 Vim/Lua 经验：几天到一周

### Q: 插件修改后如何重新加载？

A: 使用这个方法：
```vim
:lua package.loaded['模块名'] = nil
:lua require('模块名').setup()
```

或者写一个快捷命令：
```lua
vim.api.nvim_create_user_command('Reload', function()
  package.loaded['你的模块'] = nil
  require('你的模块').setup()
  print("已重新加载")
end, {})
```

### Q: 学完后能做什么？

A: 你可以：
- 创建自己的实用插件
- 为现有插件贡献代码
- 深度定制你的 Neovim 环境
- 阅读和理解其他插件源码
- 帮助其他人学习

### Q: 推荐学习哪些其他插件？

A: 完成基础学习后，可以研究：
- **Telescope** - 学习 UI 和异步
- **nvim-tree** - 学习文件系统操作
- **Comment.nvim** - 学习 Treesitter
- **which-key** - 学习延迟和提示

## 🎯 学习检查点

在开始之前，检查：
- [ ] Neovim 已安装且版本 >= 0.8
- [ ] 能打开和退出 Neovim
- [ ] 知道如何在 Neovim 中执行命令

完成示例 1 后，检查：
- [ ] 理解插件目录结构
- [ ] 能创建和加载模块
- [ ] 知道如何注册命令

完成示例 2 后，检查：
- [ ] 能读取和修改缓冲区
- [ ] 理解索引的区别
- [ ] 能处理光标位置

完成示例 3 后，检查：
- [ ] 能创建浮动窗口
- [ ] 理解窗口配置
- [ ] 能处理用户交互

完成示例 4 后，检查：
- [ ] 能设计可配置插件
- [ ] 理解完整开发流程
- [ ] 准备好创建自己的插件

## 📚 额外资源

### 官方资源
- [Neovim 官网](https://neovim.io/)
- [GitHub - neovim/neovim](https://github.com/neovim/neovim)
- [Neovim API 文档](https://neovim.io/doc/user/api.html)

### 社区资源
- [r/neovim Reddit](https://www.reddit.com/r/neovim/)
- [Awesome Neovim](https://github.com/rockerBOO/awesome-neovim)
- [Neovim Discourse](https://neovim.discourse.group/)

### 学习资源
- [Learn Lua in 15 minutes](https://tylerneylon.com/a/learn-lua/)
- [Lua 5.1 Reference Manual](https://www.lua.org/manual/5.1/)
- [Neovim Lua Guide](https://github.com/nanotee/nvim-lua-guide)

## 🚀 开始学习

准备好了吗？选择你的学习路径：

1. **新手**: 阅读 `LEARNING_ROADMAP.md` → 示例 1
2. **有经验**: 快速浏览文档 → 所有示例 → 实战
3. **实战派**: 确定目标 → 相关示例 → 开发

记住：**最重要的是动手实践！**

现在就打开 Neovim，开始你的插件开发之旅吧！🎉

---

**祝学习愉快！如果你创建了有趣的插件，欢迎分享！** 💚
