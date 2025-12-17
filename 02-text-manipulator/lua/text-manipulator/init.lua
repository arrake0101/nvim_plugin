-- ============================================================================
-- 示例 2: 文本操作插件
-- ============================================================================
-- 学习目标:
--   1. 读取和修改缓冲区内容
--   2. 获取和设置光标位置
--   3. 操作选中的文本
--   4. 处理可视模式
-- ============================================================================

local M = {}

-- 配置选项
M.config = {
  notify_on_change = true,  -- 操作后是否显示通知
}

-- ============================================================================
-- 辅助函数
-- ============================================================================

-- 获取当前行的内容
local function get_current_line()
  -- vim.api.nvim_get_current_buf() 获取当前缓冲区的 ID
  local buf = vim.api.nvim_get_current_buf()
  
  -- vim.api.nvim_win_get_cursor() 返回光标位置 {行号, 列号}
  -- 注意: 行号是 1-indexed，列号是 0-indexed
  local cursor = vim.api.nvim_win_get_cursor(0)
  local row = cursor[1]
  
  -- vim.api.nvim_buf_get_lines(buf, start, end, strict)
  -- start: 起始行（0-indexed）
  -- end: 结束行（0-indexed，不包含）
  -- strict: 是否严格检查边界
  local lines = vim.api.nvim_buf_get_lines(buf, row - 1, row, false)
  
  return lines[1], row
end

-- 设置当前行的内容
local function set_current_line(text, row)
  local buf = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_set_lines(buf, row - 1, row, false, {text})
end

-- 显示通知（如果启用）
local function notify(message)
  if M.config.notify_on_change then
    vim.notify(message, vim.log.levels.INFO)
  end
end

-- ============================================================================
-- 核心功能函数
-- ============================================================================

-- 转换当前行为大写
function M.uppercase_line()
  local line, row = get_current_line()
  if not line then
    vim.notify("无法获取当前行", vim.log.levels.ERROR)
    return
  end
  
  local upper = string.upper(line)
  set_current_line(upper, row)
  notify("已转换为大写")
end

-- 转换当前行为小写
function M.lowercase_line()
  local line, row = get_current_line()
  if not line then
    vim.notify("无法获取当前行", vim.log.levels.ERROR)
    return
  end
  
  local lower = string.lower(line)
  set_current_line(lower, row)
  notify("已转换为小写")
end

-- 切换大小写（大写变小写，小写变大写）
function M.toggle_case_line()
  local line, row = get_current_line()
  if not line then
    vim.notify("无法获取当前行", vim.log.levels.ERROR)
    return
  end
  
  -- 遍历每个字符，切换大小写
  local result = ""
  for i = 1, #line do
    local char = line:sub(i, i)
    if char:match("%u") then
      -- 如果是大写字母，转为小写
      result = result .. string.lower(char)
    elseif char:match("%l") then
      -- 如果是小写字母，转为大写
      result = result .. string.upper(char)
    else
      -- 其他字符保持不变
      result = result .. char
    end
  end
  
  set_current_line(result, row)
  notify("已切换大小写")
end

-- 反转当前行文本
function M.reverse_line()
  local line, row = get_current_line()
  if not line then
    vim.notify("无法获取当前行", vim.log.levels.ERROR)
    return
  end
  
  local reversed = string.reverse(line)
  set_current_line(reversed, row)
  notify("已反转文本")
end

-- 删除当前行的所有空格
function M.remove_spaces_line()
  local line, row = get_current_line()
  if not line then
    vim.notify("无法获取当前行", vim.log.levels.ERROR)
    return
  end
  
  -- 使用 gsub 替换所有空格
  local no_spaces = line:gsub(" ", "")
  set_current_line(no_spaces, row)
  notify("已删除空格")
end

-- 统计当前行的字符、单词和字节数
function M.count_line()
  local line, _ = get_current_line()
  if not line then
    vim.notify("无法获取当前行", vim.log.levels.ERROR)
    return
  end
  
  local char_count = vim.fn.strchars(line)  -- 字符数（Unicode aware）
  local byte_count = #line                   -- 字节数
  
  -- 计算单词数（简单实现：以空格分隔）
  local words = vim.split(line, "%s+")
  local word_count = 0
  for _, word in ipairs(words) do
    if word ~= "" then
      word_count = word_count + 1
    end
  end
  
  local message = string.format(
    "字符: %d | 单词: %d | 字节: %d",
    char_count, word_count, byte_count
  )
  vim.notify(message, vim.log.levels.INFO)
end

-- 在当前行上方插入分隔线
function M.insert_separator()
  local buf = vim.api.nvim_get_current_buf()
  local cursor = vim.api.nvim_win_get_cursor(0)
  local row = cursor[1]
  
  -- 创建一个 80 字符的分隔线
  local separator = string.rep("=", 80)
  
  -- 在当前行上方插入
  vim.api.nvim_buf_set_lines(buf, row - 1, row - 1, false, {separator})
  notify("已插入分隔线")
end

-- 复制当前行并粘贴到下方
function M.duplicate_line()
  local line, row = get_current_line()
  if not line then
    vim.notify("无法获取当前行", vim.log.levels.ERROR)
    return
  end
  
  local buf = vim.api.nvim_get_current_buf()
  -- 在当前行下方插入相同内容
  vim.api.nvim_buf_set_lines(buf, row, row, false, {line})
  
  -- 将光标移到新行
  vim.api.nvim_win_set_cursor(0, {row + 1, 0})
  notify("已复制当前行")
end

-- 获取可视选择的内容
function M.get_visual_selection()
  -- 获取可视选择的起始和结束位置
  local start_pos = vim.fn.getpos("'<")
  local end_pos = vim.fn.getpos("'>")
  
  local start_row = start_pos[2] - 1
  local start_col = start_pos[3] - 1
  local end_row = end_pos[2] - 1
  local end_col = end_pos[3]
  
  local buf = vim.api.nvim_get_current_buf()
  local lines = vim.api.nvim_buf_get_lines(buf, start_row, end_row + 1, false)
  
  -- 处理单行选择
  if #lines == 1 then
    lines[1] = string.sub(lines[1], start_col + 1, end_col)
  else
    -- 处理多行选择
    lines[1] = string.sub(lines[1], start_col + 1)
    lines[#lines] = string.sub(lines[#lines], 1, end_col)
  end
  
  return lines, start_row, end_row, start_col, end_col
end

-- 转换选中文本为大写
function M.uppercase_visual()
  local lines, start_row, end_row = M.get_visual_selection()
  
  for i, line in ipairs(lines) do
    lines[i] = string.upper(line)
  end
  
  local buf = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_set_lines(buf, start_row, end_row + 1, false, lines)
  notify("已转换选中文本为大写")
end

-- 转换选中文本为小写
function M.lowercase_visual()
  local lines, start_row, end_row = M.get_visual_selection()
  
  for i, line in ipairs(lines) do
    lines[i] = string.lower(line)
  end
  
  local buf = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_set_lines(buf, start_row, end_row + 1, false, lines)
  notify("已转换选中文本为小写")
end

-- ============================================================================
-- Setup 函数
-- ============================================================================

function M.setup(opts)
  -- 合并用户配置
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
  
  -- 创建命令 - 单行操作
  vim.api.nvim_create_user_command("TmUppercase", M.uppercase_line, 
    { desc = "转换当前行为大写" })
  vim.api.nvim_create_user_command("TmLowercase", M.lowercase_line, 
    { desc = "转换当前行为小写" })
  vim.api.nvim_create_user_command("TmToggleCase", M.toggle_case_line, 
    { desc = "切换当前行大小写" })
  vim.api.nvim_create_user_command("TmReverse", M.reverse_line, 
    { desc = "反转当前行文本" })
  vim.api.nvim_create_user_command("TmRemoveSpaces", M.remove_spaces_line, 
    { desc = "删除当前行的所有空格" })
  vim.api.nvim_create_user_command("TmCount", M.count_line, 
    { desc = "统计当前行" })
  vim.api.nvim_create_user_command("TmSeparator", M.insert_separator, 
    { desc = "插入分隔线" })
  vim.api.nvim_create_user_command("TmDuplicate", M.duplicate_line, 
    { desc = "复制当前行" })
  
  -- 创建命令 - 可视模式操作
  -- range=true 表示这个命令可以在可视模式下使用
  vim.api.nvim_create_user_command("TmUppercaseVisual", M.uppercase_visual, 
    { range = true, desc = "转换选中文本为大写" })
  vim.api.nvim_create_user_command("TmLowercaseVisual", M.lowercase_visual, 
    { range = true, desc = "转换选中文本为小写" })
  
  -- 可选：创建快捷键
  if M.config.create_keymaps then
    local keymap = vim.keymap.set
    
    -- 普通模式快捷键
    keymap('n', '<leader>tu', M.uppercase_line, { desc = "转换为大写" })
    keymap('n', '<leader>tl', M.lowercase_line, { desc = "转换为小写" })
    keymap('n', '<leader>tt', M.toggle_case_line, { desc = "切换大小写" })
    keymap('n', '<leader>tr', M.reverse_line, { desc = "反转文本" })
    keymap('n', '<leader>tc', M.count_line, { desc = "统计信息" })
    keymap('n', '<leader>td', M.duplicate_line, { desc = "复制行" })
    
    -- 可视模式快捷键
    keymap('v', '<leader>tu', M.uppercase_visual, { desc = "转换为大写" })
    keymap('v', '<leader>tl', M.lowercase_visual, { desc = "转换为小写" })
  end
  
  print("Text Manipulator 插件已加载! 试试 :TmUppercase 命令")
end

return M
