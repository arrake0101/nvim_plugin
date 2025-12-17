# 示例 4: 代码注释增强插件

## 📖 简介

这是一个实用的代码注释插件，展示了完整的 Neovim 插件开发流程。这个插件可以添加到你的实际工作流中！

## 🎯 学习目标

- ✅ 检测和处理不同的文件类型
- ✅ 实现复杂的文本处理逻辑
- ✅ 创建可配置的插件
- ✅ 处理用户自定义配置
- ✅ 与系统工具集成（如 Git）
- ✅ 创建实用的开发工具

## 🚀 使用方法

### 加载插件

```vim
:set runtimepath+=w:/project/antigravity/nvim_plugin/04-comment-enhancer
:lua require('comment-enhancer').setup()
```

### 自定义配置

```lua
require('comment-enhancer').setup({
  -- 设置作者名
  author = "你的名字",
  
  -- 添加自定义语言支持
  comment_strings = {
    mylang = "## ",
  },
  
  -- 创建快捷键
  create_keymaps = true,
  
  -- 自定义模板
  templates = {
    file_header = {
      "/**",
      " * Project: MyProject",
      " * File: %s",
      " * Author: Your Name",
      " * Date: %s",
      " */",
      "",
    }
  }
})
```

## 💻 可用命令

| 命令 | 功能 | 说明 |
|------|------|------|
| `:CommentToggle` | 切换行注释 | 在当前行添加/移除注释 |
| `:CommentBlock` | 切换块注释 | 为选中的多行添加块注释 |
| `:CommentFunction` | 插入函数注释 | 在函数上方添加文档注释 |
| `:CommentFile` | 插入文件头注释 | 在文件开头添加头部注释 |
| `:CommentSeparator` | 插入分隔线 | 添加注释分隔线 |
| `:CommentTodo` | 插入 TODO | 添加 TODO 标记 |
| `:CommentFixme` | 插入 FIXME | 添加 FIXME 标记 |
| `:CommentNote` | 插入 NOTE | 添加 NOTE 标记 |
| `:CommentAlign` | 对齐注释 | 对齐行尾注释 |

## ⌨️ 快捷键（如果启用）

启用 `create_keymaps = true` 后：

| 快捷键 | 功能 |
|--------|------|
| `<leader>cc` | 切换行注释 |
| `<leader>cb` | 切换块注释（可视模式） |
| `<leader>cf` | 插入函数注释 |
| `<leader>cF` | 插入文件头注释 |
| `<leader>cs` | 插入分隔线 |
| `<leader>ct` | 插入 TODO |
| `<leader>cx` | 插入 FIXME |
| `<leader>cn` | 插入 NOTE |
| `<leader>ca` | 对齐注释 |

## 📝 功能演示

### 1. 切换行注释

**操作**: 将光标移到代码行，执行 `:CommentToggle`

```lua
-- 之前
local x = 10

-- 之后
-- local x = 10

-- 再次执行，恢复
local x = 10
```

### 2. 块注释

**操作**: 选中多行（`V`），执行 `:CommentBlock`

```javascript
// 之前
function hello() {
  console.log("Hello");
}

// 之后
/* 
function hello() {
  console.log("Hello");
}
*/
```

### 3. 函数注释

**操作**: 在函数定义行执行 `:CommentFunction`

```lua
/** 
 * Function: calculate_sum
 * Description: 
 * Parameters: 
 * Returns: 
 */
function calculate_sum(a, b)
  return a + b
end
```

### 4. 文件头注释

**操作**: 执行 `:CommentFile`

```lua
/**
 * File: main.lua
 * Author: YourName
 * Date: 2025-12-14
 * Description: 
 */

-- 你的代码...
```

### 5. 对齐注释

**操作**: 选中多行或整个文件，执行 `:CommentAlign`

```python
# 之前
x = 10 # 这是 x
very_long_variable_name = 20 # 这是一个很长的变量
y = 30 # 这是 y

# 之后
x = 10                        # 这是 x
very_long_variable_name = 20  # 这是一个很长的变量
y = 30                        # 这是 y
```

## 🔧 支持的语言

插件支持以下编程语言（可通过配置扩展）：

### 脚本语言
- Lua (`--`)
- Python (`#`)
- Ruby (`#`)
- Bash/Shell (`#`)

### C 系列
- C/C++ (`//`)
- Java (`//`)
- JavaScript/TypeScript (`//`)
- Go (`//`)
- Rust (`//`)
- Swift (`//`)

### Web 开发
- HTML/XML (`<!-- -->`)
- CSS (`/* */`)
- SCSS/Sass (`//`)

### 其他
- Vim Script (`"`)
- SQL (`--`)
- YAML/TOML (`#`)

## 📚 核心技术学习

### 1. 获取文件类型

```lua
local filetype = vim.bo.filetype
-- 返回: "lua", "python", "javascript" 等
```

### 2. 获取文件名

```lua
-- 完整路径
local full_path = vim.api.nvim_buf_get_name(0)

-- 只获取文件名
local filename = vim.fn.fnamemodify(full_path, ":t")

-- 其他选项:
-- ":h" - 目录部分
-- ":e" - 扩展名
-- ":r" - 不含扩展名的文件名
```

### 3. 字符串转义

```lua
-- vim.pesc() - 转义特殊字符用于模式匹配
local escaped = vim.pesc("/*")
-- 在 find() 中使用
local pos = line:find(escaped, 1, true)
```

### 4. 获取缩进

```lua
local function get_indent(line)
  local indent = line:match("^%s*")
  return indent or ""
end

-- 示例:
local indent = get_indent("    local x = 10")
-- 返回: "    " (4个空格)
```

### 5. 与系统命令交互

```lua
-- 执行系统命令并获取输出
local handle = io.popen("git config user.name")
if handle then
  local result = handle:read("*a")
  handle:close()
  return result:gsub("\n", "")  -- 移除换行符
end
```

### 6. 日期和时间

```lua
-- 当前日期时间
os.date("%Y-%m-%d %H:%M:%S")  -- "2025-12-14 14:30:00"

-- 格式化选项:
-- %Y - 年 (2025)
-- %m - 月 (01-12)
-- %d - 日 (01-31)
-- %H - 时 (00-23)
-- %M - 分 (00-59)
-- %S - 秒 (00-59)
```

### 7. 表的深度合并

```lua
local default = {
  a = 1,
  b = { c = 2 }
}

local user = {
  b = { d = 3 },
  e = 4
}

local merged = vim.tbl_deep_extend("force", default, user)
-- 结果: { a = 1, b = { c = 2, d = 3 }, e = 4 }
```

### 8. 光标定位到行尾并进入插入模式

```lua
-- 移动到指定行的末尾
vim.api.nvim_win_set_cursor(0, {row, col})

-- 进入插入模式（在光标后）
vim.cmd("startinsert!")  -- ! 表示在光标后插入
```

## 🧪 实践任务

### 任务 1: 基础使用 ⭐
- [ ] 创建一个 Lua 文件
- [ ] 使用 `:CommentFile` 添加文件头
- [ ] 写一个函数，使用 `:CommentFunction` 添加注释
- [ ] 使用 `:CommentSeparator` 添加分隔线

### 任务 2: 多语言支持 ⭐⭐
创建不同语言的文件并测试：
- [ ] Python 文件 (`.py`)
- [ ] JavaScript 文件 (`.js`)
- [ ] C 文件 (`.c`)
- [ ] 验证每种语言使用正确的注释符号

### 任务 3: 自定义配置 ⭐⭐⭐

修改你的配置，添加你常用的语言：

```lua
require('comment-enhancer').setup({
  author = "你的名字",
  comment_strings = {
    -- 添加你的语言
    dart = "// ",
    elixir = "# ",
  },
  templates = {
    -- 自定义文件头模板
    file_header = {
      "// ================================",
      "// File: %s",
      "// Created: %s",
      "// ================================",
      "",
    }
  }
})
```

### 任务 4: 添加新功能 - 注释统计 ⭐⭐⭐⭐

在插件中添加一个新功能，统计文件中的注释行数：

```lua
function M.count_comments()
  local ft = get_filetype()
  local comment_str = M.config.comment_strings[ft]
  
  if not comment_str then
    vim.notify("不支持的文件类型", vim.log.levels.WARN)
    return
  end
  
  local buf = vim.api.nvim_get_current_buf()
  local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  
  local total = #lines
  local comment_count = 0
  
  for _, line in ipairs(lines) do
    local trimmed = line:match("^%s*(.-)%s*$")
    if trimmed:sub(1, #comment_str) == comment_str then
      comment_count = comment_count + 1
    end
  end
  
  local percentage = (comment_count / total * 100)
  local msg = string.format(
    "总行数: %d | 注释行: %d | 占比: %.1f%%",
    total, comment_count, percentage
  )
  vim.notify(msg, vim.log.levels.INFO)
end
```

添加命令：
```lua
vim.api.nvim_create_user_command("CommentCount", M.count_comments,
  { desc = "统计注释行数" })
```

### 任务 5: 高级 - 生成文档注释 ⭐⭐⭐⭐⭐

为函数自动生成完整的文档注释：

**挑战**: 解析函数定义，提取参数名，自动生成参数文档

```lua
function M.generate_doc()
  -- 1. 获取当前行的函数定义
  -- 2. 解析参数列表
  -- 3. 为每个参数生成文档行
  -- 4. 插入到函数上方
  
  -- 提示: use string patterns
  -- Lua: "function name(param1, param2)"
  -- Python: "def name(param1, param2):"
end
```

## 💡 代码技巧

### 安全的字符串替换

```lua
-- 只替换第一次出现
local new_str = str:gsub(pattern, replacement, 1)

-- 替换所有出现
local new_str = str:gsub(pattern, replacement)

-- 获取替换次数
local new_str, count = str:gsub(pattern, replacement)
```

### 多行模式匹配

```lua
-- 匹配函数定义 (Lua)
local func_name = line:match("function%s+([%w_]+)%s*%(")

-- 匹配函数定义 (Python)
local func_name = line:match("def%s+([%w_]+)%s*%(")

-- 匹配参数列表
local params = line:match("%((.-)%)")
```

### 处理环境变量

```lua
-- 获取环境变量
local user = vim.env.USER or vim.env.USERNAME or "Unknown"

-- Windows: USERNAME
-- Linux/Mac: USER
```

## 🐛 调试示例

在开发时添加调试输出：

```lua
-- 查看文件类型
print("Filetype:", vim.bo.filetype)

-- 查看配置
print(vim.inspect(M.config.comment_strings))

-- 查看当前行内容
print("Current line:", vim.api.nvim_get_current_line())

-- 查看光标位置
local cursor = vim.api.nvim_win_get_cursor(0)
print(string.format("Cursor: row=%d, col=%d", cursor[1], cursor[2]))
```

## 📊 插件结构最佳实践

```lua
local M = {}

-- 1. 配置在顶部
M.config = { ... }

-- 2. 私有辅助函数（local）
local function helper()
  ...
end

-- 3. 公开 API 函数
function M.public_function()
  ...
end

-- 4. Setup 函数
function M.setup(opts)
  -- 合并配置
  -- 创建命令
  -- 创建快捷键
end

-- 5. 返回模块
return M
```

## ❓ 常见问题

**Q: 如何为新语言添加支持？**
A: 在 `setup()` 中添加：
```lua
require('comment-enhancer').setup({
  comment_strings = {
    mylang = "// ",
  }
})
```

**Q: 如何修改注释模板？**
A: 在配置中覆盖 `templates`：
```lua
templates = {
  file_header = {
    "Your custom header",
    "File: %s",
  }
}
```

**Q: 如何自动从 Git 获取作者名？**
A: 插件已经实现了此功能！只需确保 Git 配置正确：
```bash
git config user.name "Your Name"
```

**Q: 能否支持多行块注释？**
A: 可以！使用 `block_comment_strings` 配置。

## 🌟 扩展想法

完成基础功能后，可以尝试添加：

1. **注释高亮**: 为 TODO、FIXME 等添加特殊高亮
2. **注释折叠**: 自动折叠大块注释
3. **文档生成**: 导出所有注释为文档
4. **注释检查**: 检查是否有未完成的 TODO
5. **团队规范**: 强制使用特定的注释格式

## 📚 相关文档

- `:help vim.bo` - 缓冲区选项
- `:help vim.fn.fnamemodify` - 文件名操作
- `:help vim.pesc` - 字符串转义
- `:help lua-patterns` - Lua 模式匹配
- `:help :startinsert` - 进入插入模式

## 🎓 完成学习

恭喜！如果你完成了所有四个示例插件的学习，你现在已经掌握了：

- ✅ Neovim 插件的基本结构
- ✅ 缓冲区和窗口操作
- ✅ 浮动窗口和 UI 创建
- ✅ 文本处理和字符串操作
- ✅ 用户配置和自定义
- ✅ 命令和快捷键创建
- ✅ 实用插件开发

### 下一步建议

1. **创建自己的插件**: 解决你日常工作中的实际问题
2. **研究优秀插件**: 阅读 Telescope、Nvim-tree 等插件源码
3. **发布插件**: 分享到 GitHub 和 Neovim 社区
4. **深入学习**: LSP、Treesitter、异步操作等高级主题

---

你已经完成了 Neovim 插件开发的学习之旅！继续创造优秀的插件吧！🎉🚀
