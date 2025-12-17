# 🎯 Neovim 插件开发学习路线图

## 👋 欢迎

欢迎来到 Neovim 插件开发的学习之旅！这个路线图将引导你从零基础到能够开发实用插件。

## 📊 学习进度追踪

在完成每个阶段后，请打勾 ✓

```
第一周：基础入门
  [ ] 了解 Neovim 和 Lua 基础
  [ ] 完成示例 1: Hello World
  [ ] 理解插件结构和加载机制

第二周：文本操作
  [ ] 学习缓冲区和光标 API
  [ ] 完成示例 2: Text Manipulator
  [ ] 掌握文本读取和修改

第三周：UI 开发
  [ ] 学习浮动窗口 API
  [ ] 完成示例 3: Floating Window
  [ ] 创建交互式界面

第四周：实战项目
  [ ] 完成示例 4: Comment Enhancer
  [ ] 理解完整的插件开发流程
  [ ] 开始构思自己的插件

第五周：进阶主题
  [ ] 研究其他优秀插件源码
  [ ] 学习 LSP 集成（可选）
  [ ] 学习 Treesitter 集成（可选）
```

## 🗺️ 详细学习路线

### 阶段 0: 准备工作 (1-2 天)

**目标**: 确保环境准备就绪

- [ ] 安装 Neovim 0.8+
  ```bash
  nvim --version
  ```
  
- [ ] 熟悉基本的 Neovim 操作
  - 进入/退出编辑器
  - 普通模式、插入模式、可视模式
  - 基本的编辑命令
  
- [ ] 了解你的 Neovim 配置位置
  ```vim
  :echo stdpath('config')
  ```

- [ ] 快速浏览 Lua 基础
  - 阅读 `docs/lua-reference.md`
  - 在 Neovim 中尝试一些 Lua 命令
  ```vim
  :lua print("Hello from Lua!")
  :lua print(vim.version())
  ```

**资源**:
- `:help lua-guide` - Neovim 内置 Lua 指南
- `docs/lua-reference.md` - 本项目的 Lua 速查

---

### 阶段 1: Hello World (2-3 天)

**目标**: 理解插件的基本结构和工作原理

📁 **目录**: `01-hello-world/`

**学习内容**:
1. 插件目录结构 (`lua/`, `plugin/`)
2. Neovim 如何加载插件
3. 创建模块和导出函数
4. 注册用户命令
5. 显示消息

**实践步骤**:
1. [ ] 阅读 `01-hello-world/README.md`
2. [ ] 加载插件并测试所有命令
3. [ ] 阅读源代码，理解每一行
4. [ ] 完成所有实践任务
5. [ ] 修改代码，添加自己的功能

**关键 API**:
- `vim.api.nvim_create_user_command()`
- `vim.notify()`
- `require()` / `return`

**检查点**:
- [ ] 能解释 `lua/` 和 `plugin/` 的区别
- [ ] 知道如何创建和注册命令
- [ ] 理解 Lua 模块的导入导出

---

### 阶段 2: 文本操作 (4-5 天)

**目标**: 掌握缓冲区操作和文本处理

📁 **目录**: `02-text-manipulator/`

**学习内容**:
1. 缓冲区 (Buffer) 的概念
2. 读取和修改缓冲区内容
3. 光标位置的获取和设置
4. 处理可视模式下的选择
5. Lua 字符串处理

**实践步骤**:
1. [ ] 阅读 `02-text-manipulator/README.md`
2. [ ] 测试所有文本操作命令
3. [ ] 理解 `get_current_line()` 的工作原理
4. [ ] 完成所有实践任务
5. [ ] 添加新的文本处理功能

**关键 API**:
- `vim.api.nvim_buf_get_lines()`
- `vim.api.nvim_buf_set_lines()`
- `vim.api.nvim_win_get_cursor()`
- `string.upper()`, `string.lower()`, `string.gsub()`

**重要概念**:
- 缓冲区行号是 0-indexed
- 光标行号是 1-indexed，列号是 0-indexed
- 可视选择的处理方式

**检查点**:
- [ ] 能读取和修改任意行的内容
- [ ] 理解索引的区别 (0-indexed vs 1-indexed)
- [ ] 能处理可视模式下的文本

---

### 阶段 3: 浮动窗口和 UI (5-7 天)

**目标**: 创建现代化的用户界面

📁 **目录**: `03-floating-window/`

**学习内容**:
1. 浮动窗口的创建和配置
2. 窗口定位和布局
3. 边框和标题设置
4. 窗口内的按键映射
5. 自动命令和事件处理

**实践步骤**:
1. [ ] 阅读 `03-floating-window/README.md`
2. [ ] 打开各种类型的浮动窗口
3. [ ] 尝试不同的边框样式和布局
4. [ ] 完成所有实践任务
5. [ ] 创建自己的 UI 组件

**关键 API**:
- `vim.api.nvim_open_win()`
- `vim.api.nvim_create_buf()`
- `vim.api.nvim_win_set_config()`
- `vim.api.nvim_create_autocmd()`

**进阶内容**:
- 响应式布局（根据编辑器大小调整）
- 输入框和菜单的实现
- 窗口事件处理

**检查点**:
- [ ] 能创建居中的浮动窗口
- [ ] 理解不同的定位方式 (editor/cursor/win)
- [ ] 能处理窗口内的用户交互

---

### 阶段 4: 实用插件开发 (7-10 天)

**目标**: 开发一个完整的实用插件

📁 **目录**: `04-comment-enhancer/`

**学习内容**:
1. 文件类型检测和处理
2. 可配置的插件设计
3. 复杂的文本处理逻辑
4. 与系统工具集成 (如 Git)
5. 用户自定义和模板系统

**实践步骤**:
1. [ ] 阅读 `04-comment-enhancer/README.md`
2. [ ] 在实际代码中使用这个插件
3. [ ] 添加你常用语言的支持
4. [ ] 自定义注释模板
5. [ ] 完成所有进阶任务

**关键技术**:
- 配置系统设计
- 多语言支持
- 模板和字符串格式化
- 系统命令执行

**检查点**:
- [ ] 理解如何设计可配置的插件
- [ ] 能根据文件类型做不同处理
- [ ] 掌握完整的插件开发流程

---

## 🎓 进阶学习 (第 5 周+)

完成所有基础示例后，你可以选择以下方向深入：

### 方向 1: 探索优秀插件

研究这些插件的源代码：

1. **Telescope.nvim** - 模糊查找器
   - 学习：UI 组件、异步操作、预览窗口
   - GitHub: nvim-telescope/telescope.nvim

2. **nvim-tree.lua** - 文件树
   - 学习：树形结构、文件系统操作、图标显示
   - GitHub: nvim-tree/nvim-tree.lua

3. **Comment.nvim** - 智能注释
   - 学习：Treesitter 集成、语法感知
   - GitHub: numToStr/Comment.nvim

4. **which-key.nvim** - 快捷键提示
   - 学习：延迟处理、动态 UI
   - GitHub: folke/which-key.nvim

### 方向 2: LSP 集成

学习如何与 Language Server Protocol 交互：

```lua
-- 示例：获取当前位置的诊断信息
vim.lsp.diagnostic.get_line_diagnostics()

-- 跳转到定义
vim.lsp.buf.definition()
```

**资源**:
- `:help lsp`
- nvim-lspconfig 插件源码

### 方向 3: Treesitter 集成

使用 Treesitter 进行语法感知的操作：

```lua
-- 获取当前节点
local node = vim.treesitter.get_node()

-- 查询语法树
local query = vim.treesitter.query.parse(...)
```

**资源**:
- `:help treesitter`
- nvim-treesitter 插件

### 方向 4: 异步操作

学习使用 `vim.loop` (libuv) 进行异步操作：

```lua
-- 异步读取文件
vim.loop.fs_open(path, "r", 438, function(err, fd)
  -- 处理文件
end)
```

**资源**:
- `:help vim.loop`
- `:help luv`

---

## 💼 项目实战建议

在学习过程中或完成后，尝试创建这些实用插件：

### 初级项目
1. **代码片段插件** - 快速插入常用代码片段
2. **TODO 管理器** - 收集和显示代码中的 TODO
3. **文件模板** - 创建新文件时自动填充模板
4. **行号切换器** - 快速切换不同的行号显示模式

### 中级项目
5. **项目笔记本** - 为每个项目管理笔记
6. **Git 冲突解决助手** - 更好地处理 merge 冲突
7. **Markdown 目录生成** - 自动生成 Markdown 文档目录
8. **时间追踪** - 追踪你在不同项目上的时间

### 高级项目
9. **迷你文件管理器** - 类似 nvim-tree 的简化版
10. **代码片段分享** - 快速分享代码到 GitHub Gist
11. **协作编辑指示器** - 显示团队成员在编辑哪些文件
12. **AI 助手集成** - 集成 ChatGPT 或其他 AI 工具

---

## 📚 推荐资源

### 官方文档（必读）
- `:help lua-guide` - Lua 编程指南
- `:help api` - Neovim API 文档
- `:help lua` - Lua 相关 Vim 帮助

### 在线资源
- [Neovim 官网](https://neovim.io/)
- [Neovim Lua Guide](https://github.com/nanotee/nvim-lua-guide)
- [Learn Lua in Y minutes](https://learnxinyminutes.com/docs/lua/)

### 本项目资源
- `docs/lua-reference.md` - Lua 快速参考
- `docs/api-reference.md` - Neovim API 快速参考
- 各示例的 README.md - 详细教程

### 社区
- [r/neovim](https://www.reddit.com/r/neovim/) - Reddit 社区
- [Neovim Discourse](https://neovim.discourse.group/) - 官方论坛
- [Matrix Chat](https://app.element.io/#/room/#neovim:matrix.org) - 实时聊天

---

## ✅ 学习检查清单

### 核心技能
- [ ] 理解 Neovim 插件的目录结构
- [ ] 能用 Lua 编写基本的模块
- [ ] 掌握缓冲区读写操作
- [ ] 能创建用户命令和快捷键
- [ ] 会创建浮动窗口
- [ ] 理解自动命令和事件
- [ ] 能设计可配置的插件
- [ ] 会处理不同的文件类型

### 工具技能
- [ ] 使用 `:lua` 命令调试
- [ ] 使用 `vim.inspect()` 查看对象
- [ ] 使用 `:messages` 查看输出
- [ ] 重新加载模块进行测试
- [ ] 阅读 Neovim 帮助文档

### 代码质量
- [ ] 编写清晰的注释
- [ ] 使用局部变量避免污染
- [ ] 提供用户配置选项
- [ ] 添加错误处理
- [ ] 编写文档和使用说明

---

## 🎯 学习建议

### 学习方法
1. **循序渐进**: 按顺序完成每个示例，不要跳过
2. **动手实践**: 必须实际运行和修改代码
3. **阅读源码**: 不仅要看教程，更要看实际代码
4. **做笔记**: 记录你的理解和遇到的问题
5. **分享交流**: 和其他学习者交流经验

### 时间安排
- 每天 1-2 小时
- 重质量不重速度
- 遇到困难时休息一下
- 完成一个阶段后再进入下一个

### 遇到问题时
1. 仔细阅读错误消息
2. 使用 `:messages` 查看完整输出
3. 查看相关的 `:help` 文档
4. 使用 `print()` 和 `vim.inspect()` 调试
5. 在社区寻求帮助（提供完整的错误信息）

---

## 📈 进度记录

记录你的学习进度：

| 日期 | 完成内容 | 学习时间 | 笔记 |
|------|---------|---------|------|
| 2025-12-14 | 开始学习 | 1h | 设置环境 |
| | | | |
| | | | |

---

## 🎉 完成目标

当你完成这个学习路线后，你应该能够：

1. ✅ 独立创建 Neovim 插件
2. ✅ 阅读和理解其他插件的源码
3. ✅ 为 Neovim 社区贡献代码
4. ✅ 根据自己的需求定制 Neovim
5. ✅ 帮助其他人学习插件开发

---

## 💬 反馈和改进

如果你：
- 发现了错误或不清楚的地方
- 有改进建议
- 创建了有趣的插件

欢迎分享和反馈！

---

祝学习愉快！记住：最好的学习方式就是动手实践。不要害怕犯错，每个错误都是学习的机会！💪

开始你的 Neovim 插件开发之旅吧！🚀
