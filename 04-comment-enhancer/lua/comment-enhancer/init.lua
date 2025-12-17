-- ============================================================================
-- 示例 4: 代码注释增强插件
-- ============================================================================
-- 这是一个实用的插件，演示了完整的插件开发流程
-- 学习目标:
--   1. 检测文件类型
--   2. 根据语言使用不同的注释符号
--   3. 创建复杂的文本处理逻辑
--   4. 插件配置和用户自定义
--   5. 创建可复用的实用工具
-- ============================================================================

local M = {}

-- ============================================================================
-- 配置
-- ============================================================================

M.config = {
  -- 各种语言的注释符号
  comment_strings = {
    -- 脚本语言
    lua = "-- ",
    python = "# ",
    ruby = "# ",
    bash = "# ",
    sh = "# ",
    zsh = "# ",
    fish = "# ",
    
    -- C 系列
    c = "// ",
    cpp = "// ",
    java = "// ",
    javascript = "// ",
    typescript = "// ",
    go = "// ",
    rust = "// ",
    swift = "// ",
    kotlin = "// ",
    csharp = "// ",
    
    -- Web
    html = "<!-- ",
    xml = "<!-- ",
    css = "/* ",
    scss = "// ",
    sass = "// ",
    
    -- 配置文件
    vim = '" ',
    vimscript = '" ',
    yaml = "# ",
    toml = "# ",
    ini = "; ",
    conf = "# ",
    
    -- 其他
    sql = "-- ",
    haskell = "-- ",
    lisp = "; ",
    scheme = "; ",
    elisp = "; ",
  },
  
  -- 块注释符号 {开始, 结束}
  block_comment_strings = {
    c = { "/*", "*/" },
    cpp = { "/*", "*/" },
    java = { "/*", "*/" },
    javascript = { "/*", "*/" },
    typescript = { "/*", "*/" },
    css = { "/*", "*/" },
    html = { "<!--", "-->" },
    xml = { "<!--", "-->" },
  },
  
  -- 注释模板
  templates = {
    -- 函数注释
    function_header = {
      "/** ",
      " * Function: %s",
      " * Description: ",
      " * Parameters: ",
      " * Returns: ",
      " */",
    },
    
    -- 文件头注释
    file_header = {
      "/**",
      " * File: %s",
      " * Author: ",
      " * Date: %s",
      " * Description: ",
      " */",
      "",
    },
    
    -- 分隔线
    separator = {
      "// " .. string.rep("=", 76),
    },
    
    -- TODO 注释
    todo = {
      "// TODO: ",
    },
    
    fixme = {
      "// FIXME: ",
    },
    
    note = {
      "// NOTE: ",
    },
  },
  
  -- 作者名（可以从 git 配置读取）
  author = "",
  
  -- 是否创建快捷键
  create_keymaps = false,
}

-- ============================================================================
-- 辅助函数
-- ============================================================================

-- 获取当前文件类型
local function get_filetype()
  return vim.bo.filetype
end

-- 获取文件名
local function get_filename()
  local full_path = vim.api.nvim_buf_get_name(0)
  return vim.fn.fnamemodify(full_path, ":t")  -- 只获取文件名
end

-- 获取当前日期
local function get_date()
  return os.date("%Y-%m-%d")
end

-- 尝试从 git 获取作者名
local function get_author_from_git()
  local handle = io.popen("git config user.name 2>/dev/null")
  if handle then
    local result = handle:read("*a")
    handle:close()
    return result:gsub("\n", "")
  end
  return ""
end

-- 获取作者名
local function get_author()
  if M.config.author ~= "" then
    return M.config.author
  end
  
  local git_author = get_author_from_git()
  if git_author ~= "" then
    return git_author
  end
  
  return vim.env.USER or vim.env.USERNAME or "Unknown"
end

-- 获取行首的缩进
local function get_indent(line)
  local indent = line:match("^%s*")
  return indent or ""
end

-- 检测当前行是否是注释
local function is_comment_line(line, comment_str)
  local trimmed = line:match("^%s*(.-)%s*$")
  return trimmed:sub(1, #comment_str) == comment_str
end

-- ============================================================================
-- 核心功能
-- ============================================================================

-- 切换行注释
function M.toggle_line_comment()
  local ft = get_filetype()
  local comment_str = M.config.comment_strings[ft]
  
  if not comment_str then
    vim.notify("不支持的文件类型: " .. ft, vim.log.levels.WARN)
    return
  end
  
  local buf = vim.api.nvim_get_current_buf()
  local cursor = vim.api.nvim_win_get_cursor(0)
  local row = cursor[1]
  
  local lines = vim.api.nvim_buf_get_lines(buf, row - 1, row, false)
  local line = lines[1]
  
  if not line then return end
  
  local indent = get_indent(line)
  local trimmed = line:match("^%s*(.-)%s*$")
  
  local new_line
  if is_comment_line(line, comment_str) then
    -- 取消注释
    new_line = indent .. trimmed:sub(#comment_str + 1)
  else
    -- 添加注释
    new_line = indent .. comment_str .. trimmed
  end
  
  vim.api.nvim_buf_set_lines(buf, row - 1, row, false, {new_line})
end

-- 切换块注释（多行）
function M.toggle_block_comment()
  local ft = get_filetype()
  local block_comments = M.config.block_comment_strings[ft]
  
  if not block_comments then
    vim.notify("该文件类型不支持块注释: " .. ft, vim.log.levels.WARN)
    return
  end
  
  local start_marker = block_comments[1]
  local end_marker = block_comments[2]
  
  local buf = vim.api.nvim_get_current_buf()
  
  -- 获取可视选择范围
  local start_pos = vim.fn.getpos("'<")
  local end_pos = vim.fn.getpos("'>")
  local start_row = start_pos[2]
  local end_row = end_pos[2]
  
  local lines = vim.api.nvim_buf_get_lines(buf, start_row - 1, end_row, false)
  
  if #lines == 0 then return end
  
  -- 检查是否已经是块注释
  local first_line = lines[1]:match("^%s*(.-)%s*$")
  local last_line = lines[#lines]:match("^%s*(.-)%s*$")
  
  if first_line:sub(1, #start_marker) == start_marker and
     last_line:sub(-#end_marker) == end_marker then
    -- 取消块注释
    lines[1] = lines[1]:gsub("^(%s*)" .. vim.pesc(start_marker), "%1", 1)
    lines[#lines] = lines[#lines]:gsub(vim.pesc(end_marker) .. "(%s*)$", "%1", 1)
  else
    -- 添加块注释
    local indent = get_indent(lines[1])
    lines[1] = indent .. start_marker .. " " .. lines[1]:match("^%s*(.*)$")
    lines[#lines] = lines[#lines] .. " " .. end_marker
  end
  
  vim.api.nvim_buf_set_lines(buf, start_row - 1, end_row, false, lines)
end

-- 插入函数头注释
function M.insert_function_header()
  local ft = get_filetype()
  local comment_str = M.config.comment_strings[ft]
  
  if not comment_str then
    vim.notify("不支持的文件类型: " .. ft, vim.log.levels.WARN)
    return
  end
  
  -- 尝试获取当前函数名
  local current_line = vim.api.nvim_get_current_line()
  local func_name = current_line:match("function%s+([%w_]+)") or
                    current_line:match("def%s+([%w_]+)") or
                    current_line:match("([%w_]+)%s*%(") or
                    "FunctionName"
  
  local template = M.config.templates.function_header
  local lines = {}
  
  for _, line in ipairs(template) do
    if line:find("%%s") then
      table.insert(lines, string.format(line, func_name))
    else
      table.insert(lines, line)
    end
  end
  
  local buf = vim.api.nvim_get_current_buf()
  local cursor = vim.api.nvim_win_get_cursor(0)
  local row = cursor[1]
  
  -- 在当前行上方插入
  vim.api.nvim_buf_set_lines(buf, row - 1, row - 1, false, lines)
end

-- 插入文件头注释
function M.insert_file_header()
  local filename = get_filename()
  local author = get_author()
  local date = get_date()
  
  local template = M.config.templates.file_header
  local lines = {}
  
  for _, line in ipairs(template) do
    if line:find("File:") then
      table.insert(lines, string.format(line, filename))
    elseif line:find("Author:") then
      table.insert(lines, line .. author)
    elseif line:find("Date:") then
      table.insert(lines, string.format(line, date))
    else
      table.insert(lines, line)
    end
  end
  
  -- 在文件开头插入
  vim.api.nvim_buf_set_lines(0, 0, 0, false, lines)
  
  vim.notify("已添加文件头注释", vim.log.levels.INFO)
end

-- 插入分隔线
function M.insert_separator()
  local ft = get_filetype()
  local comment_str = M.config.comment_strings[ft]
  
  if not comment_str then
    vim.notify("不支持的文件类型: " .. ft, vim.log.levels.WARN)
    return
  end
  
  local separator = comment_str .. string.rep("=", 76)
  
  local buf = vim.api.nvim_get_current_buf()
  local cursor = vim.api.nvim_win_get_cursor(0)
  local row = cursor[1]
  
  vim.api.nvim_buf_set_lines(buf, row - 1, row - 1, false, {separator})
end

-- 插入 TODO 注释
function M.insert_todo()
  M.insert_special_comment("todo")
end

-- 插入 FIXME 注释
function M.insert_fixme()
  M.insert_special_comment("fixme")
end

-- 插入 NOTE 注释
function M.insert_note()
  M.insert_special_comment("note")
end

-- 插入特殊注释
function M.insert_special_comment(type)
  local ft = get_filetype()
  local comment_str = M.config.comment_strings[ft]
  
  if not comment_str then
    vim.notify("不支持的文件类型: " .. ft, vim.log.levels.WARN)
    return
  end
  
  local template = M.config.templates[type]
  if not template then
    vim.notify("未知的注释类型: " .. type, vim.log.levels.ERROR)
    return
  end
  
  local buf = vim.api.nvim_get_current_buf()
  local cursor = vim.api.nvim_win_get_cursor(0)
  local row = cursor[1]
  
  -- 获取当前行的缩进
  local current_line = vim.api.nvim_buf_get_lines(buf, row - 1, row, false)[1] or ""
  local indent = get_indent(current_line)
  
  local line = indent .. comment_str .. type:upper() .. ": "
  
  vim.api.nvim_buf_set_lines(buf, row, row, false, {line})
  
  -- 将光标移到新行末尾
  vim.api.nvim_win_set_cursor(0, {row + 1, #line})
  vim.cmd("startinsert!")
end

-- 对齐行尾注释
function M.align_eol_comments()
  local ft = get_filetype()
  local comment_str = M.config.comment_strings[ft]
  
  if not comment_str then
    vim.notify("不支持的文件类型: " .. ft, vim.log.levels.WARN)
    return
  end
  
  -- 获取可视选择范围或整个缓冲区
  local start_row, end_row
  local mode = vim.fn.mode()
  
  if mode == 'v' or mode == 'V' then
    local start_pos = vim.fn.getpos("'<")
    local end_pos = vim.fn.getpos("'>")
    start_row = start_pos[2]
    end_row = end_pos[2]
  else
    start_row = 1
    end_row = vim.api.nvim_buf_line_count(0)
  end
  
  local buf = vim.api.nvim_get_current_buf()
  local lines = vim.api.nvim_buf_get_lines(buf, start_row - 1, end_row, false)
  
  -- 找到最长的代码长度
  local max_code_len = 0
  local has_comment = {}
  
  for i, line in ipairs(lines) do
    local comment_pos = line:find(vim.pesc(comment_str), 1, true)
    if comment_pos then
      has_comment[i] = comment_pos
      max_code_len = math.max(max_code_len, comment_pos - 1)
    end
  end
  
  -- 对齐到最长代码 + 2 个空格
  local align_col = max_code_len + 2
  
  for i, line in ipairs(lines) do
    if has_comment[i] then
      local code_part = line:sub(1, has_comment[i] - 1):gsub("%s+$", "")
      local comment_part = line:sub(has_comment[i])
      
      local spaces = string.rep(" ", align_col - #code_part)
      lines[i] = code_part .. spaces .. comment_part
    end
  end
  
  vim.api.nvim_buf_set_lines(buf, start_row - 1, end_row, false, lines)
  vim.notify("已对齐注释", vim.log.levels.INFO)
end

-- ============================================================================
-- Setup
-- ============================================================================

function M.setup(opts)
  -- 合并配置
  if opts then
    M.config = vim.tbl_deep_extend("force", M.config, opts)
  end
  
  -- 创建命令
  vim.api.nvim_create_user_command("CommentToggle", M.toggle_line_comment,
    { desc = "切换行注释" })
  vim.api.nvim_create_user_command("CommentBlock", M.toggle_block_comment,
    { range = true, desc = "切换块注释" })
  vim.api.nvim_create_user_command("CommentFunction", M.insert_function_header,
    { desc = "插入函数头注释" })
  vim.api.nvim_create_user_command("CommentFile", M.insert_file_header,
    { desc = "插入文件头注释" })
  vim.api.nvim_create_user_command("CommentSeparator", M.insert_separator,
    { desc = "插入分隔线" })
  vim.api.nvim_create_user_command("CommentTodo", M.insert_todo,
    { desc = "插入 TODO 注释" })
  vim.api.nvim_create_user_command("CommentFixme", M.insert_fixme,
    { desc = "插入 FIXME 注释" })
  vim.api.nvim_create_user_command("CommentNote", M.insert_note,
    { desc = "插入 NOTE 注释" })
  vim.api.nvim_create_user_command("CommentAlign", M.align_eol_comments,
    { range = true, desc = "对齐行尾注释" })
  
  -- 可选快捷键
  if M.config.create_keymaps then
    local keymap = vim.keymap.set
    
    keymap('n', '<leader>cc', M.toggle_line_comment, { desc = "切换注释" })
    keymap('v', '<leader>cb', M.toggle_block_comment, { desc = "块注释" })
    keymap('n', '<leader>cf', M.insert_function_header, { desc = "函数注释" })
    keymap('n', '<leader>cF', M.insert_file_header, { desc = "文件头注释" })
    keymap('n', '<leader>cs', M.insert_separator, { desc = "分隔线" })
    keymap('n', '<leader>ct', M.insert_todo, { desc = "TODO" })
    keymap('n', '<leader>cx', M.insert_fixme, { desc = "FIXME" })
    keymap('n', '<leader>cn', M.insert_note, { desc = "NOTE" })
    keymap('n', '<leader>ca', M.align_eol_comments, { desc = "对齐注释" })
  end
  
  print("Comment Enhancer 插件已加载! 试试 :CommentToggle 命令")
end

return M
