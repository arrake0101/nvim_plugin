-- ============================================================================
-- 示例 3: 浮动窗口插件
-- ============================================================================
-- 学习目标:
--   1. 创建浮动窗口
--   2. 配置窗口样式和位置
--   3. 创建交互式 UI
--   4. 处理窗口事件和按键
-- ============================================================================

local M = {}

-- 配置选项
M.config = {
  width = 60,
  height = 20,
  border = "rounded",  -- "none", "single", "double", "rounded", "solid", "shadow"
  title = " 浮动窗口示例 ",
  title_pos = "center",  -- "left", "center", "right"
}

-- 当前打开的窗口和缓冲区
local win_id = nil
local buf_id = nil

-- ============================================================================
-- 辅助函数
-- ============================================================================

-- 计算居中的窗口位置
local function get_window_config(width, height)
  -- 获取编辑器尺寸
  local ui = vim.api.nvim_list_uis()[1]
  local editor_width = ui.width
  local editor_height = ui.height
  
  -- 计算居中位置
  local row = math.floor((editor_height - height) / 2)
  local col = math.floor((editor_width - width) / 2)
  
  return {
    relative = "editor",  -- 相对于编辑器
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",    -- 最小化样式（无行号等）
    border = M.config.border,
    title = M.config.title,
    title_pos = M.config.title_pos,
  }
end

-- 检查窗口是否打开
local function is_window_open()
  return win_id ~= nil and vim.api.nvim_win_is_valid(win_id)
end

-- ============================================================================
-- 核心功能
-- ============================================================================

-- 关闭浮动窗口
function M.close()
  if is_window_open() then
    vim.api.nvim_win_close(win_id, true)
    win_id = nil
  end
  
  -- 删除缓冲区
  if buf_id and vim.api.nvim_buf_is_valid(buf_id) then
    vim.api.nvim_buf_delete(buf_id, { force = true })
    buf_id = nil
  end
end

-- 切换窗口显示/隐藏
function M.toggle()
  if is_window_open() then
    M.close()
  else
    M.open()
  end
end

-- 打开浮动窗口
function M.open()
  -- 如果已经打开，先关闭
  if is_window_open() then
    M.close()
  end
  
  -- 创建新缓冲区
  buf_id = vim.api.nvim_create_buf(false, true)  -- (listed, scratch)
  
  -- 设置缓冲区选项
  vim.api.nvim_buf_set_option(buf_id, 'bufhidden', 'wipe')
  vim.api.nvim_buf_set_option(buf_id, 'filetype', 'floatingwindow')
  
  -- 获取窗口配置
  local win_config = get_window_config(M.config.width, M.config.height)
  
  -- 创建浮动窗口
  win_id = vim.api.nvim_open_win(buf_id, true, win_config)
  
  -- 设置窗口选项
  vim.api.nvim_win_set_option(win_id, 'wrap', false)
  vim.api.nvim_win_set_option(win_id, 'cursorline', true)
  
  -- 添加示例内容
  M.populate_buffer()
  
  -- 设置按键映射
  M.setup_keymaps()
  
  -- 设置自动关闭
  M.setup_autoclose()
end

-- 填充缓冲区内容
function M.populate_buffer()
  local content = {
    "欢迎使用浮动窗口插件！",
    "",
    "这是一个演示浮动窗口的示例插件。",
    "",
    "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━",
    "",
    "📌 功能特性:",
    "",
    "  • 居中显示",
    "  • 可自定义边框",
    "  • 可自定义标题",
    "  • 支持快捷键操作",
    "  • 自动高亮当前行",
    "",
    "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━",
    "",
    "⌨️  快捷键:",
    "",
    "  q / <Esc>  - 关闭窗口",
    "  r          - 刷新内容",
    "  i          - 显示信息",
    "  h          - 显示帮助",
    "",
    "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━",
    "",
    "当前时间: " .. os.date("%Y-%m-%d %H:%M:%S"),
    "Neovim 版本: " .. vim.fn.execute("version"):match("NVIM v[^\n]+"),
  }
  
  -- 设置缓冲区内容
  vim.api.nvim_buf_set_lines(buf_id, 0, -1, false, content)
  
  -- 设置为只读
  vim.api.nvim_buf_set_option(buf_id, 'modifiable', false)
  vim.api.nvim_buf_set_option(buf_id, 'readonly', true)
end

-- 设置按键映射
function M.setup_keymaps()
  local keymaps = {
    ['q'] = M.close,
    ['<Esc>'] = M.close,
    ['r'] = function()
      -- 刷新内容
      vim.api.nvim_buf_set_option(buf_id, 'modifiable', true)
      vim.api.nvim_buf_set_option(buf_id, 'readonly', false)
      M.populate_buffer()
      vim.notify("内容已刷新", vim.log.levels.INFO)
    end,
    ['i'] = function()
      local info = string.format(
        "窗口 ID: %d\n缓冲区 ID: %d\n宽度: %d\n高度: %d",
        win_id, buf_id, M.config.width, M.config.height
      )
      vim.notify(info, vim.log.levels.INFO)
    end,
    ['h'] = function()
      vim.notify("按 q 或 Esc 关闭窗口", vim.log.levels.INFO)
    end,
  }
  
  -- 创建按键映射
  for key, action in pairs(keymaps) do
    vim.keymap.set('n', key, action, {
      buffer = buf_id,
      noremap = true,
      silent = true,
      nowait = true,
    })
  end
end

-- 设置自动关闭（失去焦点时）
function M.setup_autoclose()
  -- 创建自动命令组
  local group = vim.api.nvim_create_augroup("FloatingWindowAutoClose", { clear = true })
  
  -- 当离开窗口时关闭
  vim.api.nvim_create_autocmd("WinLeave", {
    group = group,
    buffer = buf_id,
    callback = function()
      -- 延迟关闭，避免某些情况下的问题
      vim.defer_fn(function()
        if is_window_open() then
          M.close()
        end
      end, 50)
    end,
  })
end

-- ============================================================================
-- 高级功能: 创建输入框
-- ============================================================================

-- 显示输入框
function M.show_input()
  -- 创建输入缓冲区
  local input_buf = vim.api.nvim_create_buf(false, true)
  
  -- 配置小窗口
  local width = 40
  local height = 1
  local ui = vim.api.nvim_list_uis()[1]
  
  local input_win_config = {
    relative = "editor",
    width = width,
    height = height,
    row = math.floor((ui.height - height) / 2),
    col = math.floor((ui.width - width) / 2),
    style = "minimal",
    border = "rounded",
    title = " 输入内容 ",
    title_pos = "center",
  }
  
  -- 创建窗口
  local input_win = vim.api.nvim_open_win(input_buf, true, input_win_config)
  
  -- 设置为插入模式
  vim.cmd("startinsert")
  
  -- 回车确认
  vim.keymap.set('i', '<CR>', function()
    -- 获取输入内容
    local lines = vim.api.nvim_buf_get_lines(input_buf, 0, -1, false)
    local input = lines[1] or ""
    
    -- 关闭输入窗口
    vim.api.nvim_win_close(input_win, true)
    vim.api.nvim_buf_delete(input_buf, { force = true })
    
    -- 显示输入内容
    if input ~= "" then
      vim.notify("你输入了: " .. input, vim.log.levels.INFO)
    end
  end, { buffer = input_buf, noremap = true })
  
  -- Esc 取消
  vim.keymap.set('i', '<Esc>', function()
    vim.api.nvim_win_close(input_win, true)
    vim.api.nvim_buf_delete(input_buf, { force = true })
  end, { buffer = input_buf, noremap = true })
end

-- ============================================================================
-- 高级功能: 创建选择菜单
-- ============================================================================

function M.show_menu()
  -- 关闭现有窗口
  if is_window_open() then
    M.close()
  end
  
  -- 创建缓冲区
  buf_id = vim.api.nvim_create_buf(false, true)
  
  -- 菜单选项
  local menu_items = {
    "1. 打开浮动窗口",
    "2. 显示输入框",
    "3. 显示系统信息",
    "4. 退出",
  }
  
  -- 创建窗口
  local win_config = get_window_config(40, #menu_items + 4)
  win_id = vim.api.nvim_open_win(buf_id, true, win_config)
  
  -- 设置内容
  local content = { "请选择一个选项:", "" }
  vim.list_extend(content, menu_items)
  
  vim.api.nvim_buf_set_lines(buf_id, 0, -1, false, content)
  vim.api.nvim_buf_set_option(buf_id, 'modifiable', false)
  
  -- 设置窗口选项
  vim.api.nvim_win_set_option(win_id, 'cursorline', true)
  
  -- 移动光标到第一个选项
  vim.api.nvim_win_set_cursor(win_id, {3, 0})
  
  -- 设置按键
  local function handle_selection()
    local row = vim.api.nvim_win_get_cursor(win_id)[1]
    local choice = row - 2  -- 减去标题行
    
    M.close()
    
    if choice == 1 then
      M.open()
    elseif choice == 2 then
      M.show_input()
    elseif choice == 3 then
      local info = string.format(
        "操作系统: %s\nNeovim: %s\nLua: %s",
        vim.loop.os_uname().sysname,
        vim.fn.execute("version"):match("NVIM v[^\n]+"),
        _VERSION
      )
      vim.notify(info, vim.log.levels.INFO)
    elseif choice == 4 then
      -- 已经关闭了
    end
  end
  
  vim.keymap.set('n', '<CR>', handle_selection, { buffer = buf_id, noremap = true })
  vim.keymap.set('n', 'q', M.close, { buffer = buf_id, noremap = true })
  vim.keymap.set('n', '<Esc>', M.close, { buffer = buf_id, noremap = true })
end

-- ============================================================================
-- Setup
-- ============================================================================

function M.setup(opts)
  -- 合并配置
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
  
  -- 创建命令
  vim.api.nvim_create_user_command("FloatOpen", M.open, 
    { desc = "打开浮动窗口" })
  vim.api.nvim_create_user_command("FloatClose", M.close, 
    { desc = "关闭浮动窗口" })
  vim.api.nvim_create_user_command("FloatToggle", M.toggle, 
    { desc = "切换浮动窗口" })
  vim.api.nvim_create_user_command("FloatInput", M.show_input, 
    { desc = "显示输入框" })
  vim.api.nvim_create_user_command("FloatMenu", M.show_menu, 
    { desc = "显示菜单" })
  
  -- 可选快捷键
  if M.config.create_keymaps then
    vim.keymap.set('n', '<leader>fo', M.open, { desc = "打开浮动窗口" })
    vim.keymap.set('n', '<leader>ft', M.toggle, { desc = "切换浮动窗口" })
    vim.keymap.set('n', '<leader>fm', M.show_menu, { desc = "显示菜单" })
  end
  
  print("Floating Window 插件已加载! 试试 :FloatOpen 命令")
end

return M
