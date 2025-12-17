# Neovim API 快速参考

Neovim 插件开发中最常用的 API 函数速查。

## 📚 目录

- [缓冲区操作](#缓冲区操作)
- [窗口操作](#窗口操作)
- [光标操作](#光标操作)
- [命令和快捷键](#命令和快捷键)
- [自动命令](#自动命令)
- [UI 和消息](#ui-和消息)
- [文件和路径](#文件和路径)
- [实用函数](#实用函数)

## 缓冲区操作

### 获取缓冲区

```lua
-- 当前缓冲区
local buf = vim.api.nvim_get_current_buf()

-- 获取所有缓冲区
local bufs = vim.api.nvim_list_bufs()

-- 检查缓冲区是否有效
if vim.api.nvim_buf_is_valid(buf) then
  -- ...
end

-- 检查缓冲区是否已加载
if vim.api.nvim_buf_is_loaded(buf) then
  -- ...
end
```

### 创建缓冲区

```lua
-- 创建新缓冲区
local buf = vim.api.nvim_create_buf(
  false,  -- listed: 是否在缓冲区列表中
  true    -- scratch: 是否为临时缓冲区
)
```

### 读取内容

```lua
-- 读取行 (0-indexed, end 不包含)
local lines = vim.api.nvim_buf_get_lines(
  buf,    -- 缓冲区 ID (0 表示当前)
  start,  -- 起始行 (0-indexed)
  end_,   -- 结束行 (0-indexed, -1 表示末尾)
  strict  -- 是否严格检查边界
)

-- 示例: 读取所有行
local all_lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)

-- 读取当前行
local current_line = vim.api.nvim_get_current_line()

-- 读取指定行
local line = vim.api.nvim_buf_get_lines(0, 5, 6, false)[1]
```

### 修改内容

```lua
-- 设置行
vim.api.nvim_buf_set_lines(
  buf,    -- 缓冲区 ID
  start,  -- 起始行
  end_,   -- 结束行
  strict, -- 是否严格
  lines   -- 字符串数组
)

-- 示例: 替换第一行
vim.api.nvim_buf_set_lines(0, 0, 1, false, {"New first line"})

-- 示例: 在末尾添加
local count = vim.api.nvim_buf_line_count(0)
vim.api.nvim_buf_set_lines(0, count, count, false, {"New line"})

-- 示例: 清空缓冲区
vim.api.nvim_buf_set_lines(0, 0, -1, false, {})

-- 设置当前行
vim.api.nvim_set_current_line("New content")
```

### 缓冲区信息

```lua
-- 获取缓冲区名称（文件路径）
local name = vim.api.nvim_buf_get_name(buf)

-- 设置缓冲区名称
vim.api.nvim_buf_set_name(buf, "filename.txt")

-- 获取行数
local count = vim.api.nvim_buf_line_count(buf)

-- 获取缓冲区变量
local value = vim.api.nvim_buf_get_var(buf, "my_var")

-- 设置缓冲区变量
vim.api.nvim_buf_set_var(buf, "my_var", "value")
```

### 缓冲区选项

```lua
-- 获取选项
local ft = vim.api.nvim_buf_get_option(buf, 'filetype')

-- 设置选项
vim.api.nvim_buf_set_option(buf, 'modifiable', false)

-- 常用选项:
-- 'filetype'    - 文件类型
-- 'modifiable'  - 是否可修改
-- 'readonly'    - 只读
-- 'buftype'     - 缓冲区类型
-- 'bufhidden'   - 隐藏时的行为

-- 使用 vim.bo (更简洁)
vim.bo[buf].filetype = 'lua'
vim.bo[buf].modifiable = false
```

### 删除缓冲区

```lua
-- 删除缓冲区
vim.api.nvim_buf_delete(buf, {
  force = true,      -- 强制删除
  unload = false     -- 只是卸载而不删除
})
```

## 窗口操作

### 获取窗口

```lua
-- 当前窗口
local win = vim.api.nvim_get_current_win()

-- 获取所有窗口
local wins = vim.api.nvim_list_wins()

-- 检查窗口是否有效
if vim.api.nvim_win_is_valid(win) then
  -- ...
end

-- 获取窗口的缓冲区
local buf = vim.api.nvim_win_get_buf(win)
```

### 创建浮动窗口

```lua
local buf = vim.api.nvim_create_buf(false, true)

local win = vim.api.nvim_open_win(buf, true, {
  relative = 'editor',  -- 'editor', 'win', 'cursor'
  width = 50,
  height = 20,
  row = 10,
  col = 10,
  style = 'minimal',
  border = 'rounded',   -- 'none', 'single', 'double', 'rounded', 'solid', 'shadow'
  title = ' Title ',
  title_pos = 'center', -- 'left', 'center', 'right'
})
```

### 窗口配置

```lua
-- 获取窗口配置
local config = vim.api.nvim_win_get_config(win)

-- 设置窗口配置
vim.api.nvim_win_set_config(win, {
  width = 60,
  height = 25,
})
```

### 窗口选项

```lua
-- 获取选项
local wrap = vim.api.nvim_win_get_option(win, 'wrap')

-- 设置选项
vim.api.nvim_win_set_option(win, 'cursorline', true)

-- 常用选项:
-- 'wrap'        - 自动换行
-- 'cursorline'  - 高亮当前行
-- 'number'      - 行号
-- 'relativenumber' - 相对行号

-- 使用 vim.wo
vim.wo[win].cursorline = true
```

### 关闭窗口

```lua
-- 关闭窗口
vim.api.nvim_win_close(win, force)
```

## 光标操作

```lua
-- 获取光标位置 (1-indexed row, 0-indexed col)
local cursor = vim.api.nvim_win_get_cursor(win)
local row = cursor[1]
local col = cursor[2]

-- 设置光标位置
vim.api.nvim_win_set_cursor(win, {row, col})

-- 示例: 移到行首
vim.api.nvim_win_set_cursor(0, {row, 0})

-- 示例: 移到文件开头
vim.api.nvim_win_set_cursor(0, {1, 0})
```

## 命令和快捷键

### 用户命令

```lua
-- 创建命令
vim.api.nvim_create_user_command(
  'MyCommand',           -- 命令名
  function(opts)         -- 回调函数
    print(opts.args)     -- 命令参数
  end,
  {
    nargs = '*',         -- 参数数量: 0, 1, *, +, ?
    desc = '命令描述',
    range = true,        -- 支持范围
    bang = true,         -- 支持 !
    complete = 'file',   -- 补全类型
  }
)

-- 删除命令
vim.api.nvim_del_user_command('MyCommand')
```

### 快捷键映射

```lua
-- 创建映射
vim.keymap.set(
  'n',                   -- 模式: n, i, v, x, etc.
  '<leader>ff',          -- 按键
  function()             -- 动作
    print("Pressed!")
  end,
  {
    desc = '描述',
    noremap = true,      -- 非递归
    silent = true,       -- 静默
    nowait = true,       -- 不等待
    buffer = buf,        -- 缓冲区局部
    expr = false,        -- 表达式映射
  }
)

-- 删除映射
vim.keymap.del('n', '<leader>ff')

-- 旧式 API (仍然可用)
vim.api.nvim_set_keymap('n', '<leader>ff', ':echo "Hi"<CR>', {
  noremap = true,
  silent = true
})
```

### 模式简写

- `'n'` - Normal
- `'i'` - Insert
- `'v'` - Visual + Select
- `'x'` - Visual
- `'s'` - Select
- `'c'` - Command-line
- `'t'` - Terminal

## 自动命令

```lua
-- 创建自动命令组
local group = vim.api.nvim_create_augroup('MyGroup', {
  clear = true  -- 清除已存在的
})

-- 创建自动命令
vim.api.nvim_create_autocmd('BufWritePre', {
  group = group,
  pattern = '*.lua',
  callback = function(args)
    print("Saving lua file:", args.file)
  end,
  desc = '保存 Lua 文件时',
})

-- 多个事件
vim.api.nvim_create_autocmd({'BufEnter', 'BufWinEnter'}, {
  callback = function()
    -- ...
  end
})

-- 使用命令而不是回调
vim.api.nvim_create_autocmd('BufWritePost', {
  pattern = '*.lua',
  command = 'echo "Saved!"'
})

-- 删除自动命令组
vim.api.nvim_del_augroup_by_name('MyGroup')
```

### 常用事件

- `BufEnter` - 进入缓冲区
- `BufLeave` - 离开缓冲区
- `BufWritePre` - 保存前
- `BufWritePost` - 保存后
- `FileType` - 文件类型检测
- `InsertEnter` - 进入插入模式
- `InsertLeave` - 离开插入模式
- `WinEnter` - 进入窗口
- `WinLeave` - 离开窗口
- `VimResized` - 窗口大小改变

## UI 和消息

```lua
-- 显示消息
print("Simple message")

-- 通知（更好）
vim.notify("Message", vim.log.levels.INFO)

-- 日志级别
vim.log.levels.DEBUG
vim.log.levels.INFO
vim.log.levels.WARN
vim.log.levels.ERROR

-- 错误消息
vim.api.nvim_err_writeln("Error message")

-- 输入
local input = vim.fn.input("Enter text: ")

-- 确认对话框
local choice = vim.fn.confirm("Continue?", "&Yes\n&No", 1)
-- 返回: 1 (Yes), 2 (No)

-- 获取编辑器尺寸
local ui = vim.api.nvim_list_uis()[1]
local width = ui.width
local height = ui.height
```

## 文件和路径

```lua
-- 获取当前文件名
local filename = vim.fn.expand('%')        -- 相对路径
local fullpath = vim.fn.expand('%:p')      -- 绝对路径
local basename = vim.fn.expand('%:t')      -- 只有文件名
local dirname = vim.fn.expand('%:h')       -- 目录
local extension = vim.fn.expand('%:e')     -- 扩展名

-- 修改路径
local name = vim.fn.fnamemodify(path, ':t')  -- 文件名
-- :p - 完整路径
-- :h - 目录
-- :t - 文件名
-- :r - 去除扩展名
-- :e - 扩展名

-- 检查文件存在
if vim.fn.filereadable(path) == 1 then
  -- 文件存在
end

-- 检查目录存在
if vim.fn.isdirectory(path) == 1 then
  -- 目录存在
end

-- 创建目录
vim.fn.mkdir(path, 'p')  -- 'p' 创建父目录

-- 获取工作目录
local cwd = vim.fn.getcwd()

-- 改变目录
vim.cmd('cd ' .. path)
```

## 实用函数

### Vimscript 函数

```lua
-- 调用 Vimscript 函数
vim.fn.function_name(args)

-- 示例
local len = vim.fn.strlen("hello")
local upper = vim.fn.toupper("hello")
```

### 执行命令

```lua
-- 执行 Vim 命令
vim.cmd('edit file.txt')
vim.cmd('set number')

-- 多行命令
vim.cmd([[
  set number
  set relativenumber
]])

-- 获取命令输出
local output = vim.fn.execute('version')
```

### 选项操作

```lua
-- 全局选项
vim.o.number = true
vim.o.wrap = false

-- 缓冲区选项
vim.bo.filetype = 'lua'

-- 窗口选项
vim.wo.cursorline = true

-- 使用 opt (推荐，更灵活)
vim.opt.number = true
vim.opt.tabstop = 4
```

### 可视选择

```lua
-- 获取可视选择的位置
local start_pos = vim.fn.getpos("'<")
local end_pos = vim.fn.getpos("'>")

-- 位置格式: [bufnum, lnum, col, off]
local start_row = start_pos[2]
local start_col = start_pos[3]
local end_row = end_pos[2]
local end_col = end_pos[3]

-- 获取选中的文本
local mode = vim.fn.mode()
if mode == 'v' or mode == 'V' then
  local lines = vim.api.nvim_buf_get_lines(0, start_row-1, end_row, false)
  -- 处理选中的文本
end
```

### 定时器和延迟

```lua
-- 延迟执行
vim.defer_fn(function()
  print("Delayed")
end, 1000)  -- 1000ms

-- 调度到事件循环
vim.schedule(function()
  print("Scheduled")
end)

-- 创建定时器
local timer = vim.loop.new_timer()
timer:start(1000, 1000, vim.schedule_wrap(function()
  print("Every second")
end))

-- 停止定时器
timer:stop()
```

### 字符串工具

```lua
-- 分割
local parts = vim.split("a,b,c", ",")  -- {"a", "b", "c"}

-- 去除首尾空白
local trimmed = vim.trim("  hello  ")  -- "hello"

-- 检查前缀
vim.startswith("hello", "he")  -- true

-- 检查后缀
vim.endswith("hello", "lo")  -- true

-- 格式化打印
print(vim.inspect(table))  -- 美化打印表
```

## 📝 常用模式

### 安全地获取/设置选项

```lua
local ok, value = pcall(vim.api.nvim_buf_get_option, buf, 'filetype')
if ok then
  print("Filetype:", value)
end
```

### 检查功能是否可用

```lua
if vim.fn.has('nvim-0.8') == 1 then
  -- Neovim 0.8+ 的功能
end
```

### 获取当前单词

```lua
local word = vim.fn.expand('<cword>')
```

### 跳转到位置

```lua
vim.api.nvim_win_set_cursor(0, {line, col})
vim.cmd('normal! zz')  -- 居中显示
```

---

这个 API 参考涵盖了 Neovim 插件开发的核心功能。配合 `:help api` 使用！
