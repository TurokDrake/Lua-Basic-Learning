-- 全局变量和局部变量
-- 声明的变量默认是全局变量（global）
-- for 循环的条件的变量是局部变量
-- 要声明局部变量，使用 local 关键字

for i=1,2 do
	local temp="循环内部才能访问我"
	print(temp)
end

print("尝试在外部访问循环内声明的局部变量：")
print(temp) 
print()

function Test1()
	temp2="方法里"
end

print("调用方法前打印全局变量 temp2：")
print(temp2)

print("调用方法后打印全局变量 temp2：")
Test1()
print(temp2)
print()

-- 多脚本执行
-- 可以执行另一个 lua 脚本中的代码，然后再继续执行本脚本
-- 使用 require("脚本名")，也可以使用单引号
-- 脚本名无需加后缀
-- require 执行过的脚本，再次使用 require 调用无法再次执行
-- 因为没有卸载
--[[
使用 require() 时，可以在调用的脚本中添加 return xxx
这样 require() 结束后会返回那个值
通常使用的场景是，我们需要使用另一个脚本的临时变量时，
会调用那个脚本并返回我们需要的值
]]
print("准备执行 test 脚本：")
require("test")
print("尝试访问 test 脚本里的全局变量:" .. testA)
--print("尝试访问 test 脚本里的局部变量" .. localTestA) -- 访问失败

print()

-- 脚本卸载
-- 再次调用已加载的脚本，不会执行那个脚本，需要卸载后才能加载
-- 卸载的步骤，1.检查该脚本是否加载；2.如果已经加载，就卸载
-- package.loaded 是一个表
print("未卸载已有的脚本，执行脚本：")
require("test")
print()
print(package.loaded["test"]) -- test 脚本是否加载，如果加载了，返回 true
-- 将其置为空即卸载
package.loaded["test"]=nil
print("卸载后再次调用该脚本：")
require("test")
print()

-- 大 G 表
-- 大 G 表的名称是 _G
-- 大 G 表是一个表，存储了所有全局变量，不会存储局部变量
print("打印大 G 表：")
for k,v in pairs(_G) do
	print(k,v)
end
