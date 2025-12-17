# 示例 2: 文本操作插件

## 📖 简介

这个插件演示了如何读取和修改 Neovim 缓冲区的内容。你将学习到 Neovim 文本操作的核心 API。

## 🎯 学习目标

- ✅ 读取和修改缓冲区内容
- ✅ 获取和设置光标位置
- ✅ 处理单行和多行文本
- ✅ 操作可视模式选中的文本
- ✅ 使用 Lua 字符串处理函数

## 🚀 使用方法

### 加载插件

```vim
:set runtimepath+=w:/project/antigravity/nvim_plugin/02-text-manipulator
:lua require('text-manipulator').setup()
```

或使用配置：

```lua
require('text-manipulator').setup({
  notify_on_change = true,    -- 操作后显示通知
  create_keymaps = true        -- 创建快捷键
})
```

## 💻 可用命令

### 单行操作

| 命令 | 功能 | 示例 |
|------|------|------|
| `:TmUppercase` | 转换当前行为大写 | hello → HELLO |
| `:TmLowercase` | 转换当前行为小写 | HELLO → hello |
| `:TmToggleCase` | 切换大小写 | Hello → hELLO |
| `:TmReverse` | 反转文本 | hello → olleh |
| `:TmRemoveSpaces` | 删除所有空格 | hello world → helloworld |
| `:TmCount` | 统计字符/单词/字节 | 显示统计信息 |
| `:TmSeparator` | 插入分隔线 | 插入 80 个 = |
| `:TmDuplicate` | 复制当前行到下方 | 创建行的副本 |

### 可视模式操作

| 命令 | 功能 |
|------|------|
| `:TmUppercaseVisual` | 转换选中文本为大写 |
| `:TmLowercaseVisual` | 转换选中文本为小写 |

**使用方法**:
1. 进入可视模式（`v` 或 `V`）
2. 选择文本
3. 执行命令（例如 `:TmUppercaseVisual`）

## ⌨️ 快捷键（如果启用）

启用 `create_keymaps = true` 后可用：

### 普通模式
- `<leader>tu` - 转换为大写
- `<leader>tl` - 转换为小写
- `<leader>tt` - 切换大小写
- `<leader>tr` - 反转文本
- `<leader>tc` - 统计信息
- `<leader>td` - 复制行

### 可视模式
- `<leader>tu` - 转换选中为大写
- `<leader>tl` - 转换选中为小写

## 📝 核心 API 学习

### 1. 获取当前缓冲区

```lua
local buf = vim.api.nvim_get_current_buf()
```

- 返回当前缓冲区的 ID（数字）
- 缓冲区 ID 用于所有缓冲区操作

### 2. 获取光标位置

```lua
local cursor = vim.api.nvim_win_get_cursor(0)
local row = cursor[1]    -- 行号（1-indexed）
local col = cursor[2]    -- 列号（0-indexed）
```

**注意**: 行号从 1 开始，列号从 0 开始！

### 3. 读取缓冲区行

```lua
vim.api.nvim_buf_get_lines(
  buf,      -- 缓冲区 ID
  start,    -- 起始行（0-indexed）
  end_,     -- 结束行（0-indexed，不包含）
  strict    -- 是否严格检查边界
)
```

**示例**:
```lua
-- 读取第 1 行（Lua 中的索引）
-- 在 Neovim 中是第 2 行
local lines = vim.api.nvim_buf_get_lines(buf, 1, 2, false)
print(lines[1])  -- 第一行的内容
```

### 4. 设置缓冲区行

```lua
vim.api.nvim_buf_set_lines(
  buf,      -- 缓冲区 ID
  start,    -- 起始行（0-indexed）
  end_,     -- 结束行（0-indexed，不包含）
  strict,   -- 是否严格检查边界
  lines     -- 字符串数组
)
```

**示例**:
```lua
-- 替换第 2 行
vim.api.nvim_buf_set_lines(buf, 1, 2, false, {"新内容"})
```

### 5. 设置光标位置

```lua
vim.api.nvim_win_set_cursor(
  0,         -- 窗口 ID（0 表示当前窗口）
  {row, col} -- {行号（1-indexed）, 列号（0-indexed）}
)
```

## 🔢 索引注意事项

这是初学者最容易混淆的地方！

| API | 行号索引 | 列号索引 |
|-----|----------|----------|
| `nvim_buf_get_lines` | 0-indexed | N/A |
| `nvim_buf_set_lines` | 0-indexed | N/A |
| `nvim_win_get_cursor` | 1-indexed | 0-indexed |
| `nvim_win_set_cursor` | 1-indexed | 0-indexed |

**记忆技巧**:
- 缓冲区操作（buf_xxx）→ 0-indexed
- 光标操作（cursor）→ 行 1-indexed，列 0-indexed

## 🧪 实践任务

### 任务 1: 基础使用 ⭐
- [ ] 写一行文本 "Hello World"
- [ ] 使用 `:TmUppercase` 转换为大写
- [ ] 使用 `:TmReverse` 反转文本
- [ ] 使用 `:TmCount` 查看统计

### 任务 2: 理解 API ⭐⭐
- [ ] 在代码中找到 `get_current_line()` 函数
- [ ] 理解它是如何工作的
- [ ] 尝试修改它，使其返回当前列号
```lua
local function get_current_line()
  local buf = vim.api.nvim_get_current_buf()
  local cursor = vim.api.nvim_win_get_cursor(0)
  local row = cursor[1]
  local col = cursor[2]  -- 添加这行
  
  local lines = vim.api.nvim_buf_get_lines(buf, row - 1, row, false)
  
  return lines[1], row, col  -- 修改返回值
end
```

### 任务 3: 添加新功能 ⭐⭐⭐

#### 3.1 添加首字母大写功能
在 `init.lua` 中添加：

```lua
function M.capitalize_line()
  local line, row = get_current_line()
  if not line or #line == 0 then return end
  
  -- 提示：使用 string.sub 和 string.upper
  local capitalized = string.upper(string.sub(line, 1, 1)) .. string.sub(line, 2)
  set_current_line(capitalized, row)
  notify("已首字母大写")
end
```

然后在 `setup()` 中添加命令：
```lua
vim.api.nvim_create_user_command("TmCapitalize", M.capitalize_line, 
  { desc = "首字母大写" })
```

#### 3.2 添加单词计数功能（高级）
创建一个函数 `count_words_in_buffer()`，统计整个缓冲区的单词数。

提示：
```lua
function M.count_words_in_buffer()
  local buf = vim.api.nvim_get_current_buf()
  -- 获取所有行: vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  -- 统计每行的单词
  -- 显示总数
end
```

### 任务 4: 可视模式操作 ⭐⭐⭐⭐
- [ ] 选择多行文本
- [ ] 使用 `:TmUppercaseVisual` 转换
- [ ] 理解 `get_visual_selection()` 函数的工作原理
- [ ] 尝试添加一个 `reverse_visual()` 函数，反转选中的文本

## 💡 代码解析

### 获取可视选择

```lua
-- 获取可视选择的起始位置
local start_pos = vim.fn.getpos("'<")  -- '< 是可视选择的起始标记
local end_pos = vim.fn.getpos("'>")    -- '> 是可视选择的结束标记

-- getpos 返回：[bufnum, lnum, col, off]
local start_row = start_pos[2] - 1  -- 转换为 0-indexed
local end_row = end_pos[2] - 1
```

### 字符串处理

```lua
-- Lua 字符串函数
string.upper("hello")        -- "HELLO"
string.lower("HELLO")        -- "hello"
string.reverse("hello")      -- "olleh"
string.gsub("a b c", " ", "") -- "abc" (替换所有空格)
string.sub("hello", 1, 2)    -- "he" (子字符串)
```

### 表（Table）操作

```lua
-- vim.tbl_deep_extend: 深度合并表
local default = { a = 1, b = { c = 2 } }
local user = { b = { d = 3 } }
local result = vim.tbl_deep_extend("force", default, user)
-- result = { a = 1, b = { c = 2, d = 3 } }
```

## 🐛 常见问题

**Q: 为什么行号要减 1？**
```lua
local row = cursor[1]  -- cursor 返回的是 1-indexed
vim.api.nvim_buf_get_lines(buf, row - 1, row, false)  -- API 需要 0-indexed
```
A: `nvim_win_get_cursor` 返回 1-indexed，但 `nvim_buf_get_lines` 需要 0-indexed。

**Q: 如何获取整个缓冲区的内容？**
```lua
local all_lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
```
A: 使用 `-1` 作为结束行表示缓冲区末尾。

**Q: 可以跨多个缓冲区操作吗？**
A: 可以！只需要获取不同的缓冲区 ID：
```lua
local buffers = vim.api.nvim_list_bufs()  -- 获取所有缓冲区
for _, buf in ipairs(buffers) do
  -- 操作每个缓冲区
end
```

## 🔍 调试技巧

在开发时，使用这些调试语句：

```lua
-- 查看光标位置
local cursor = vim.api.nvim_win_get_cursor(0)
print(vim.inspect(cursor))  -- 输出: { 1, 0 }

-- 查看行内容
local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
print(vim.inspect(lines))

-- 查看缓冲区 ID
print("Current buffer:", vim.api.nvim_get_current_buf())
```

## 📚 相关文档

- `:help nvim_buf_get_lines` - 读取缓冲区行
- `:help nvim_buf_set_lines` - 设置缓冲区行
- `:help nvim_win_get_cursor` - 获取光标位置
- `:help nvim_win_set_cursor` - 设置光标位置
- `:help lua-string` - Lua 字符串函数
- `:help api` - 完整 API 文档

## 🎓 下一步

完成所有任务后，继续学习：
- **示例 3**: 浮动窗口插件 - 学习如何创建 UI

---

很好！现在你已经掌握了 Neovim 文本操作的基础！继续加油！🚀
