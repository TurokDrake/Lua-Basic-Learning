print("------条件分支语句------")

-- lua 中只有 if，没有 switch，switch 需要自己实现
-- lua 中，多分支语句需要使用 elseif，elseif 间不能加空格
-- 单分支 if 语句
a = true
if a == true then 
	print("单分支条件语句输出内容：" .. "a 为 true")
end

-- 双分支 if 语句
x = 10
y = 5
if x > y then
	print("x 大于 y 时，输出：" .. "小黑子")
else
	print("x 小于 y 时，输出：" .. "鸡脚")
end

-- 多分支 if 语句
iceA = 2
iceB = 2
iceC = 3
if iceA == 1 then
	print("iceA 等于 1 时" .. "执行这条语句")
elseif iceB == 2 then
	print("iceB 等于 2 时" .. "执行这条语句")
end

-- 嵌套语句
A = 10
B = 20
if A==10 then
	print("A=10,执行这条语句")
	if B==20 then
		print("B=20,执行嵌套语句")
	end
end