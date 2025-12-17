# Lua 基础快速参考

这是一个专门为 Neovim 插件开发准备的 Lua 速查表。

## 📚 目录

- [变量和类型](#变量和类型)
- [字符串](#字符串)
- [表（Table）](#表table)
- [函数](#函数)
- [控制流](#控制流)
- [模块](#模块)
- [常用模式](#常用模式)

## 变量和类型

### 变量声明

```lua
-- 局部变量（推荐）
local x = 10
local name = "Neovim"
local is_active = true

-- 全局变量（避免使用）
global_var = 20

-- 多重赋值
local a, b, c = 1, 2, 3

-- 交换变量
a, b = b, a
```

### 基本类型

```lua
-- nil（空值）
local empty = nil

-- boolean（布尔）
local is_true = true
local is_false = false

-- number（数字）
local integer = 42
local float = 3.14

-- string（字符串）
local str = "Hello"
local multiline = [[
  这是
  多行字符串
]]

-- table（表/数组/字典）
local list = {1, 2, 3}
local dict = {name = "Lua", year = 1993}

-- function（函数）
local func = function() return "Hi" end
```

### 类型检查

```lua
type(x)  -- 返回类型名称字符串

if type(x) == "string" then
  print("x 是字符串")
end
```

## 字符串

### 字符串操作

```lua
-- 连接
local result = "Hello " .. "World"  -- "Hello World"

-- 长度
local len = #"Hello"  -- 5

-- 子字符串
string.sub("Hello", 1, 3)   -- "Hel" (1-indexed, 包含)
"Hello":sub(1, 3)           -- 也可以这样写

-- 大小写
string.upper("hello")  -- "HELLO"
string.lower("HELLO")  -- "hello"

-- 查找
string.find("Hello World", "World")  -- 返回位置: 7, 11

-- 替换
string.gsub("hello", "l", "L")       -- "heLLo"
string.gsub("hello", "l", "L", 1)    -- "heLlo" (只替换一次)

-- 反转
string.reverse("hello")  -- "olleh"

-- 重复
string.rep("ab", 3)  -- "ababab"

-- 格式化
string.format("Name: %s, Age: %d", "Alice", 25)
```

### 字符串模式匹配

Lua 使用模式（pattern）而不是正则表达式。

```lua
-- 特殊字符
-- %s - 空白字符
-- %d - 数字
-- %a - 字母
-- %w - 字母或数字
-- %u - 大写字母
-- %l - 小写字母
-- %p - 标点符号

-- 匹配示例
local name = "hello123"
name:match("%a+")      -- "hello" (一个或多个字母)
name:match("%d+")      -- "123" (一个或多个数字)

-- 获取缩进
local line = "    local x = 10"
local indent = line:match("^%s*")  -- "    "

-- 提取内容
local func_name = "function hello()":match("function%s+(%w+)")
-- 结果: "hello"

-- 量词
-- %s+ : 一个或多个空白
-- %s* : 零个或多个空白
-- %s? : 零个或一个空白
```

## 表（Table）

表是 Lua 中唯一的复合数据结构。

### 数组风格

```lua
-- 创建数组（1-indexed!）
local arr = {10, 20, 30}

-- 访问元素
print(arr[1])  -- 10 (注意：从 1 开始！)

-- 添加元素
table.insert(arr, 40)      -- 在末尾添加
table.insert(arr, 1, 5)    -- 在位置 1 插入

-- 删除元素
table.remove(arr, 2)       -- 删除位置 2 的元素
local last = table.remove(arr)  -- 删除并返回最后一个

-- 长度
print(#arr)

-- 排序
table.sort(arr)

-- 连接为字符串
table.concat(arr, ", ")  -- "10, 20, 30"
```

### 字典风格

```lua
-- 创建字典
local person = {
  name = "Alice",
  age = 25,
  city = "Beijing"
}

-- 访问
print(person.name)      -- "Alice"
print(person["name"])   -- 也可以这样

-- 添加/修改
person.job = "Developer"
person["hobby"] = "Coding"

-- 删除
person.city = nil

-- 检查键是否存在
if person.name then
  print("Name exists")
end
```

### 遍历表

```lua
-- 遍历数组
local arr = {10, 20, 30}
for i, value in ipairs(arr) do
  print(i, value)
end

-- 遍历字典
local dict = {a = 1, b = 2, c = 3}
for key, value in pairs(dict) do
  print(key, value)
end

-- 只遍历键
for key in pairs(dict) do
  print(key)
end
```

### Vim 表操作

```lua
-- 深度合并
local t1 = {a = 1, b = {c = 2}}
local t2 = {b = {d = 3}, e = 4}
local merged = vim.tbl_deep_extend("force", t1, t2)
-- 结果: {a = 1, b = {c = 2, d = 3}, e = 4}

-- 扁平化数组
vim.tbl_flatten({{1, 2}, {3, 4}})  -- {1, 2, 3, 4}

-- 映射
vim.tbl_map(function(x) return x * 2 end, {1, 2, 3})
-- 结果: {2, 4, 6}

-- 过滤
vim.tbl_filter(function(x) return x > 2 end, {1, 2, 3, 4})
-- 结果: {3, 4}

-- 检查是否为空
vim.tbl_isempty({})  -- true
```

## 函数

### 函数定义

```lua
-- 标准函数
function greet(name)
  return "Hello, " .. name
end

-- 匿名函数
local greet = function(name)
  return "Hello, " .. name
end

-- 多返回值
function get_pos()
  return 10, 20
end
local x, y = get_pos()

-- 可选参数
function say(message, times)
  times = times or 1  -- 默认值
  for i = 1, times do
    print(message)
  end
end

-- 可变参数
function sum(...)
  local args = {...}  -- 收集所有参数到表
  local total = 0
  for _, num in ipairs(args) do
    total = total + num
  end
  return total
end

sum(1, 2, 3, 4)  -- 10
```

### 高阶函数

```lua
-- 函数作为参数
function apply(func, value)
  return func(value)
end

local result = apply(string.upper, "hello")  -- "HELLO"

-- 返回函数
function make_adder(n)
  return function(x)
    return x + n
  end
end

local add5 = make_adder(5)
print(add5(10))  -- 15
```

## 控制流

### if-else

```lua
if condition then
  -- 代码
elseif other_condition then
  -- 代码
else
  -- 代码
end

-- 简写（三元运算符的替代）
local max = a > b and a or b

-- 检查 nil
if value then
  -- value 不是 nil 也不是 false
end

-- 明确检查 nil
if value == nil then
  -- value 是 nil
end

-- 检查空值（nil 或空字符串）
if not value or value == "" then
  -- 空值
end
```

### 循环

```lua
-- while 循环
while condition do
  -- 代码
end

-- repeat-until (至少执行一次)
repeat
  -- 代码
until condition

-- for 数值循环
for i = 1, 10 do
  print(i)  -- 1 到 10
end

for i = 10, 1, -1 do
  print(i)  -- 10 到 1（递减）
end

for i = 0, 10, 2 do
  print(i)  -- 0, 2, 4, 6, 8, 10
end

-- for 遍历循环
for i, value in ipairs(array) do
  print(i, value)
end

for key, value in pairs(table) do
  print(key, value)
end

-- break
for i = 1, 10 do
  if i == 5 then
    break
  end
end

-- 注意：Lua 没有 continue！
-- 使用这个模式代替:
for i = 1, 10 do
  if i == 5 then
    goto continue
  end
  print(i)
  ::continue::
end
```

## 模块

### 创建模块

```lua
-- mymodule.lua
local M = {}

-- 私有函数
local function private_helper()
  return "private"
end

-- 公开函数
function M.public_function()
  return "public"
end

M.constant = 42

return M
```

### 使用模块

```lua
-- 加载模块
local mymodule = require('mymodule')

-- 使用
print(mymodule.public_function())
print(mymodule.constant)

-- 清除缓存（开发时有用）
package.loaded['mymodule'] = nil
local mymodule = require('mymodule')  -- 重新加载
```

## 常用模式

### 默认值

```lua
-- 方式 1: or
local value = user_input or "default"

-- 方式 2: 检查 nil
local value = user_input
if value == nil then
  value = "default"
end

-- 方式 3: 表合并
local config = vim.tbl_deep_extend("force", default_config, user_config or {})
```

### 安全调用

```lua
-- 检查函数存在
if type(callback) == "function" then
  callback()
end

-- pcall (protected call)
local ok, result = pcall(function()
  return risky_operation()
end)

if ok then
  print("Success:", result)
else
  print("Error:", result)  -- result 是错误消息
end
```

### 闭包

```lua
function create_counter()
  local count = 0
  
  return {
    increment = function()
      count = count + 1
      return count
    end,
    
    get = function()
      return count
    end
  }
end

local counter = create_counter()
counter.increment()  -- 1
counter.increment()  -- 2
print(counter.get()) -- 2
```

### 面向对象风格

```lua
-- 方式 1: 简单对象
local Person = {}

function Person:new(name, age)
  local obj = {
    name = name,
    age = age
  }
  
  function obj:greet()
    return "Hello, I'm " .. self.name
  end
  
  return obj
end

local alice = Person:new("Alice", 25)
print(alice:greet())

-- 方式 2: 元表（更高级）
local Person = {}
Person.__index = Person

function Person:new(name, age)
  local obj = setmetatable({}, Person)
  obj.name = name
  obj.age = age
  return obj
end

function Person:greet()
  return "Hello, I'm " .. self.name
end
```

### 错误处理

```lua
-- assert
local value = assert(get_value(), "Failed to get value")

-- error
if not valid then
  error("Invalid input")
end

-- pcall 捕获错误
local ok, err = pcall(risky_function)
if not ok then
  print("Error:", err)
end
```

## Neovim 特定的 Lua

### vim 全局对象

```lua
-- API
vim.api.*

-- 选项
vim.o.*   -- 全局选项
vim.bo.*  -- 缓冲区选项
vim.wo.*  -- 窗口选项
vim.opt.* -- 选项对象（推荐）

-- 函数
vim.fn.*  -- Vimscript 函数

-- 环境
vim.env.* -- 环境变量

-- 日志
vim.log.levels.DEBUG
vim.log.levels.INFO
vim.log.levels.WARN
vim.log.levels.ERROR
```

### 有用的工具函数

```lua
-- 打印对象
print(vim.inspect(table))

-- 通知
vim.notify("Message", vim.log.levels.INFO)

-- 分割字符串
vim.split("a,b,c", ",")  -- {"a", "b", "c"}

-- 列表扩展
vim.list_extend({1, 2}, {3, 4})  -- {1, 2, 3, 4}

-- 延迟执行
vim.defer_fn(function()
  print("Delayed")
end, 1000)  -- 1000ms 后执行

-- 调度到主循环
vim.schedule(function()
  print("Scheduled")
end)
```

## 💡 最佳实践

1. **总是使用 `local`**: 避免全局变量污染
2. **使用模块模式**: `local M = {}; return M`
3. **缓存 API 函数**: `local api = vim.api`
4. **检查 nil**: 使用 `or` 提供默认值
5. **使用 pcall**: 捕获可能的错误
6. **命名规范**: 
   - 变量: `snake_case`
   - 常量: `UPPER_SNAKE_CASE`
   - 私有函数: `_private_function`
7. **注释代码**: 特别是复杂的逻辑

## 📚 常用代码片段

### 安全的表访问

```lua
local value = opts and opts.key or default
```

### 条件执行

```lua
condition and action() or alternative()
```

### 遍历并修改

```lua
for i, item in ipairs(list) do
  list[i] = transform(item)
end
```

### 映射数组

```lua
local doubled = vim.tbl_map(function(x) 
  return x * 2 
end, numbers)
```

---

这个速查表涵盖了 Neovim 插件开发所需的大部分 Lua 知识。保存它作为参考！
