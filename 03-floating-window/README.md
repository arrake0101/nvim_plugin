# 示例 3: 浮动窗口插件

## 📖 简介

这个插件展示了如何在 Neovim 中创建浮动窗口（Floating Window），这是创建现代 UI 的关键技术。

## 🎯 学习目标

- ✅ 创建浮动窗口
- ✅ 配置窗口样式、边框和标题
- ✅ 计算居中位置
- ✅ 创建交互式 UI
- ✅ 处理窗口事件和按键映射
- ✅ 实现输入框和菜单

## 🚀 使用方法

### 加载插件

```vim
:set runtimepath+=w:/project/antigravity/nvim_plugin/03-floating-window
:lua require('floating-window').setup()
```

### 自定义配置

```lua
require('floating-window').setup({
  width = 80,              -- 窗口宽度
  height = 25,             -- 窗口高度
  border = "double",       -- 边框样式
  title = " 我的标题 ",    -- 窗口标题
  title_pos = "left",      -- 标题位置
  create_keymaps = true,   -- 创建快捷键
})
```

## 💻 可用命令

| 命令 | 功能 |
|------|------|
| `:FloatOpen` | 打开浮动窗口 |
| `:FloatClose` | 关闭浮动窗口 |
| `:FloatToggle` | 切换窗口显示 |
| `:FloatInput` | 显示输入框 |
| `:FloatMenu` | 显示选择菜单 |

## ⌨️ 窗口内快捷键

打开浮动窗口后，可以使用：

| 按键 | 功能 |
|------|------|
| `q` 或 `<Esc>` | 关闭窗口 |
| `r` | 刷新内容 |
| `i` | 显示窗口信息 |
| `h` | 显示帮助 |

## ⌨️ 全局快捷键（如果启用）

启用 `create_keymaps = true` 后：

- `<leader>fo` - 打开浮动窗口
- `<leader>ft` - 切换浮动窗口
- `<leader>fm` - 显示菜单

## 📝 核心 API 学习

### 1. 创建浮动窗口

```lua
-- 创建缓冲区
local buf = vim.api.nvim_create_buf(
  false,  -- listed: 是否在缓冲区列表中显示
  true    -- scratch: 临时缓冲区，关闭时自动删除
)

-- 窗口配置
local win_config = {
  relative = "editor",     -- 相对于编辑器定位
  width = 50,
  height = 20,
  row = 10,                -- Y 坐标
  col = 10,                -- X 坐标
  style = "minimal",       -- 最小化样式
  border = "rounded",      -- 边框样式
}

-- 创建窗口
local win = vim.api.nvim_open_win(
  buf,         -- 缓冲区 ID
  true,        -- enter: 是否进入窗口
  win_config   -- 配置
)
```

### 2. 边框样式

`border` 选项可以是：

- `"none"` - 无边框
- `"single"` - 单线边框 `┌─┐│└┘`
- `"double"` - 双线边框 `╔═╗║╚╝`
- `"rounded"` - 圆角边框 `╭─╮│╰╯`
- `"solid"` - 实心边框
- `"shadow"` - 阴影效果

或者自定义边框字符数组：
```lua
border = { "╔", "═", "╗", "║", "╝", "═", "╚", "║" }
```

### 3. 相对定位

`relative` 选项：

- `"editor"` - 相对于整个编辑器
- `"win"` - 相对于当前窗口
- `"cursor"` - 相对于光标位置

```lua
-- 在光标位置显示
{
  relative = "cursor",
  width = 30,
  height = 5,
  row = 1,  -- 光标下方 1 行
  col = 0,  -- 光标同列
}
```

### 4. 窗口标题

```lua
{
  title = " 标题文本 ",
  title_pos = "center",  -- "left", "center", "right"
}
```

### 5. 获取编辑器尺寸

```lua
local ui = vim.api.nvim_list_uis()[1]
local width = ui.width
local height = ui.height
```

### 6. 计算居中位置

```lua
local function center_window(win_width, win_height)
  local ui = vim.api.nvim_list_uis()[1]
  
  local row = math.floor((ui.height - win_height) / 2)
  local col = math.floor((ui.width - win_width) / 2)
  
  return row, col
end
```

### 7. 窗口和缓冲区选项

```lua
-- 窗口选项
vim.api.nvim_win_set_option(win, 'wrap', false)
vim.api.nvim_win_set_option(win, 'cursorline', true)

-- 缓冲区选项
vim.api.nvim_buf_set_option(buf, 'modifiable', false)
vim.api.nvim_buf_set_option(buf, 'readonly', true)
vim.api.nvim_buf_set_option(buf, 'bufhidden', 'wipe')
```

### 8. 关闭窗口

```lua
-- 关闭窗口
vim.api.nvim_win_close(win_id, force)

-- 删除缓冲区
vim.api.nvim_buf_delete(buf_id, { force = true })
```

### 9. 检查窗口是否有效

```lua
if vim.api.nvim_win_is_valid(win_id) then
  -- 窗口仍然存在
end
```

### 10. 缓冲区局部按键映射

```lua
vim.keymap.set('n', 'q', close_function, {
  buffer = buf_id,     -- 只在这个缓冲区有效
  noremap = true,
  silent = true,
  nowait = true,       -- 不等待其他按键
})
```

## 📐 布局示例

### 居中窗口
```lua
local ui = vim.api.nvim_list_uis()[1]
local width = 50
local height = 20

{
  relative = "editor",
  width = width,
  height = height,
  row = math.floor((ui.height - height) / 2),
  col = math.floor((ui.width - width) / 2),
}
```

### 右下角窗口
```lua
local ui = vim.api.nvim_list_uis()[1]
local width = 40
local height = 15

{
  relative = "editor",
  width = width,
  height = height,
  row = ui.height - height - 2,
  col = ui.width - width - 2,
}
```

### 跟随光标
```lua
{
  relative = "cursor",
  width = 30,
  height = 10,
  row = 1,
  col = 0,
}
```

## 🧪 实践任务

### 任务 1: 基础使用 ⭐
- [ ] 执行 `:FloatOpen` 打开窗口
- [ ] 尝试所有窗口内快捷键（q, r, i, h）
- [ ] 执行 `:FloatMenu` 查看菜单
- [ ] 执行 `:FloatInput` 测试输入框

### 任务 2: 修改样式 ⭐⭐
修改 `setup()` 配置，尝试不同的样式：

```lua
require('floating-window').setup({
  width = 100,
  height = 30,
  border = "double",
  title = " 我的窗口 ",
  title_pos = "left",
})
```

尝试所有边框样式："none", "single", "double", "rounded", "solid"

### 任务 3: 创建自定义窗口 ⭐⭐⭐

在代码中添加一个新函数，创建一个右下角的通知窗口：

```lua
function M.show_notification(message)
  local ui = vim.api.nvim_list_uis()[1]
  local width = 40
  local height = 5
  
  local buf = vim.api.nvim_create_buf(false, true)
  
  local config = {
    relative = "editor",
    width = width,
    height = height,
    row = ui.height - height - 2,
    col = ui.width - width - 2,
    style = "minimal",
    border = "rounded",
  }
  
  local win = vim.api.nvim_open_win(buf, false, config)
  
  -- 设置内容
  local lines = { "", "  " .. message, "" }
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  
  -- 3 秒后自动关闭
  vim.defer_fn(function()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
  end, 3000)
end
```

添加命令：
```lua
vim.api.nvim_create_user_command("FloatNotify", 
  function(opts)
    M.show_notification(opts.args)
  end,
  { nargs = 1, desc = "显示通知" })
```

测试：`:FloatNotify "Hello!"`

### 任务 4: 创建分隔窗口 ⭐⭐⭐⭐

创建一个左右分隔的窗口，左边显示菜单，右边显示内容：

```lua
function M.show_split_window()
  -- 提示：创建两个相邻的浮动窗口
  -- 左窗口: col = x, width = w1
  -- 右窗口: col = x + w1, width = w2
end
```

### 任务 5: 高级 - 进度条 ⭐⭐⭐⭐⭐

创建一个显示进度条的浮动窗口：

```lua
function M.show_progress()
  -- 创建窗口
  -- 使用 vim.defer_fn 或定时器更新进度
  -- 显示进度条: [=====>    ] 50%
end
```

## 💡 自动命令（Autocmd）

### 失去焦点时关闭窗口

```lua
local group = vim.api.nvim_create_augroup("FloatAutoClose", { clear = true })

vim.api.nvim_create_autocmd("WinLeave", {
  group = group,
  buffer = buf_id,
  callback = function()
    vim.defer_fn(function()
      if vim.api.nvim_win_is_valid(win_id) then
        vim.api.nvim_win_close(win_id, true)
      end
    end, 50)
  end,
})
```

### 窗口大小改变时重新定位

```lua
vim.api.nvim_create_autocmd("VimResized", {
  callback = function()
    if vim.api.nvim_win_is_valid(win_id) then
      local config = get_window_config(width, height)
      vim.api.nvim_win_set_config(win_id, config)
    end
  end,
})
```

## 🐛 调试技巧

```lua
-- 检查窗口信息
print(vim.inspect(vim.api.nvim_win_get_config(win_id)))

-- 列出所有窗口
print(vim.inspect(vim.api.nvim_list_wins()))

-- 检查缓冲区选项
print(vim.inspect(vim.api.nvim_buf_get_option(buf_id, 'filetype')))
```

## 🎨 高级技巧

### 高亮组

为浮动窗口添加自定义高亮：

```lua
-- 定义高亮组
vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#ffffff", bg = "#000000" })
vim.api.nvim_set_hl(0, "FloatTitle", { fg = "#00ff00", bold = true })

-- 在窗口配置中使用
{
  border = "rounded",
  title = " Title ",
  title_highlight = "FloatTitle",
}

-- 设置窗口高亮
vim.api.nvim_win_set_option(win_id, 'winhl', 'Normal:Normal,FloatBorder:FloatBorder')
```

### 响应式尺寸

根据编辑器大小自动调整：

```lua
local ui = vim.api.nvim_list_uis()[1]
local width = math.min(80, math.floor(ui.width * 0.8))
local height = math.min(30, math.floor(ui.height * 0.8))
```

## ❓ 常见问题

**Q: 窗口被其他窗口遮挡了？**
A: 浮动窗口使用 `zindex` 控制层级，默认是 50。可以设置更高的值：
```lua
{ zindex = 100 }
```

**Q: 如何让窗口透明？**
A: 使用 `winblend` 选项：
```lua
vim.api.nvim_win_set_option(win_id, 'winblend', 20)  -- 0-100
```

**Q: 如何阻止自动关闭？**
A: 不要设置 `WinLeave` 自动命令，或者使用 `noautocmd`。

**Q: 可以在浮动窗口中编辑文本吗？**
A: 可以！只需要设置：
```lua
vim.api.nvim_buf_set_option(buf_id, 'modifiable', true)
vim.api.nvim_buf_set_option(buf_id, 'readonly', false)
```

## 📚 相关文档

- `:help nvim_open_win` - 创建窗口
- `:help nvim_win_set_config` - 配置窗口
- `:help nvim_create_buf` - 创建缓冲区
- `:help api-floatwin` - 浮动窗口 API
- `:help nvim_create_autocmd` - 自动命令

## 🌟 实际应用

浮动窗口在这些流行插件中使用：

- **Telescope** - 模糊查找器
- **nvim-cmp** - 自动补全
- **lazy.nvim** - 插件管理器
- **which-key** - 快捷键提示

## 🎓 下一步

完成所有任务后，继续学习：
- **示例 4**: 实用插件 - 创建真实可用的插件

---

恭喜！你已经掌握了浮动窗口的核心技术！🎉
