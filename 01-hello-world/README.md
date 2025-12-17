# 示例 1: Hello World 插件

## 📖 简介

这是最简单的 Neovim 插件示例，帮助你理解 Neovim 插件的基本结构和工作原理。

## 🎯 学习目标

- ✅ 理解 Neovim 插件的目录结构
- ✅ 学习如何用 Lua 编写插件
- ✅ 学习如何创建用户命令
- ✅ 学习如何在 Neovim 中显示消息
- ✅ 理解插件的加载机制

## 📁 文件结构

```
01-hello-world/
├── lua/
│   └── hello-world/
│       └── init.lua          # 主模块文件（核心逻辑）
├── plugin/
│   └── hello-world.lua       # 自动加载入口
└── README.md                 # 本文件
```

### 目录说明

- **`lua/`**: 存放 Lua 模块代码
  - Neovim 会自动将这个目录添加到 Lua 的搜索路径
  - 可以使用 `require('hello-world')` 加载模块
  
- **`plugin/`**: 存放自动执行的脚本
  - 这个目录下的文件会在 Neovim 启动时自动执行
  - 通常用于注册命令、设置快捷键等

- **`lua/hello-world/init.lua`**: 当你 `require('hello-world')` 时，会加载这个文件

## 🚀 使用方法

### 方法 1: 临时加载（推荐学习时使用）

1. 打开 Neovim
2. 执行以下命令：
```vim
:set runtimepath+=w:/project/antigravity/nvim_plugin/01-hello-world
:lua require('hello-world').setup()
```

### 方法 2: 使用插件管理器（lazy.nvim）

在你的 Neovim 配置中添加：

```lua
{
  dir = "w:/project/antigravity/nvim_plugin/01-hello-world",
  name = "hello-world",
  config = function()
    require("hello-world").setup()
  end
}
```

### 方法 3: 手动添加到 runtimepath

在你的 `init.lua` 中添加：

```lua
vim.opt.runtimepath:append("w:/project/antigravity/nvim_plugin/01-hello-world")
```

## 💻 可用命令

加载插件后，你可以使用以下命令：

| 命令 | 功能 |
|------|------|
| `:HelloWorld` | 显示 Hello World 消息 |
| `:HelloTime` | 显示当前时间 |
| `:HelloVersion` | 显示 Neovim 版本 |

## 🔧 自定义配置

你可以在 `setup()` 函数中传入配置选项：

```lua
require('hello-world').setup({
  greeting = "你好",        -- 自定义问候语
  create_keymap = true      -- 创建快捷键 <leader>hw
})
```

添加自定义问候语后，会额外创建 `:HelloCustom` 命令。

## 📝 代码解析

### 1. 模块结构

```lua
local M = {}  -- 创建模块表

function M.say_hello()
  -- 函数实现
end

return M  -- 返回模块表
```

这是 Lua 模块的标准模式。`M` 是一个表（table），我们将函数添加到这个表中，最后返回它。

### 2. 创建用户命令

```lua
vim.api.nvim_create_user_command(
  "HelloWorld",              -- 命令名称
  M.say_hello,               -- 命令执行时调用的函数
  { desc = "显示消息" }      -- 选项：描述
)
```

### 3. 显示消息

```lua
-- 方法 1: 使用 vim.notify（推荐）
vim.notify("消息内容", vim.log.levels.INFO)

-- 方法 2: 使用 print
print("消息内容")
```

### 4. 避免重复加载

```lua
if vim.g.loaded_hello_world then
  return
end
vim.g.loaded_hello_world = true
```

这是防止插件被重复加载的标准做法。

## 🧪 实践任务

完成以下任务来巩固学习：

### 任务 1: 基础使用 ⭐
- [ ] 加载插件
- [ ] 执行 `:HelloWorld` 命令
- [ ] 执行 `:HelloTime` 命令
- [ ] 执行 `:HelloVersion` 命令

### 任务 2: 修改代码 ⭐⭐
- [ ] 修改 `say_hello()` 函数，显示你自己的消息
- [ ] 重新加载插件并测试（提示：使用 `:source` 或重启）

### 任务 3: 添加新功能 ⭐⭐⭐
- [ ] 添加一个新函数 `show_buffer_name()`，显示当前缓冲区的名称
  - 提示：使用 `vim.api.nvim_buf_get_name(0)`
- [ ] 为新函数创建命令 `:HelloBuffer`

### 任务 4: 创建快捷键 ⭐⭐⭐
- [ ] 修改 setup 函数，添加快捷键 `<leader>ht` 来显示时间
  - 提示：使用 `vim.keymap.set()`

## 💡 提示和技巧

### 重新加载模块

在开发插件时，修改代码后需要重新加载：

```vim
" 清除模块缓存
:lua package.loaded['hello-world'] = nil

" 重新加载
:lua require('hello-world').setup()
```

### 查看帮助

```vim
:help nvim_create_user_command
:help vim.notify
:help lua-guide
```

### 调试输出

```lua
-- 打印变量值
print("Debug:", variable)

-- 格式化打印复杂对象
print(vim.inspect(some_table))
```

## 🔍 深入理解

### Neovim 如何找到插件？

Neovim 在启动时会：
1. 扫描 `runtimepath` 中所有目录的 `plugin/` 文件夹
2. 自动执行其中的 `.lua` 和 `.vim` 文件
3. 将 `lua/` 目录添加到 Lua 的搜索路径

### require() 工作原理

```lua
require('hello-world')
```

Neovim 会在 `lua/` 目录下查找：
1. `hello-world.lua`
2. `hello-world/init.lua`

在我们的例子中，找到的是第二个文件。

### 为什么要用模块表？

```lua
local M = {}
-- ...
return M
```

这样做的好处：
- **封装**: 避免全局命名空间污染
- **可重用**: 其他模块可以导入使用
- **可测试**: 容易进行单元测试

## ❓ 常见问题

**Q: 修改代码后没有生效？**
A: 使用 `package.loaded['hello-world'] = nil` 清除模块缓存后重新加载。

**Q: 提示找不到模块？**
A: 确保 `runtimepath` 包含了插件目录。使用 `:set runtimepath?` 检查。

**Q: plugin/ 目录下的文件一定会执行吗？**
A: 是的，只要目录在 `runtimepath` 中，启动时会自动执行。

## 🎓 下一步

完成所有任务后，继续学习：
- **示例 2**: 文本操作插件 - 学习如何读取和修改缓冲区内容

## 📚 相关文档

- `:help lua-guide` - Neovim Lua 编程指南
- `:help api` - Neovim API 文档
- `:help runtimepath` - 运行时路径说明
- `:help nvim_create_user_command` - 创建用户命令

---

做得好！你已经创建了第一个 Neovim 插件！🎉
