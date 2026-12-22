--[[
多变量赋值、函数多返回值、and 和 or
]]

-- 多变量赋值
print("一一对应：")
a,b,c=1,2,true
print(a)
print(b)
print(c)

print()

print("如果给了多余的值：")
a,b,c=1,2,true,"hero"
print(a)
print(b)
print(c)

print()

print("如果给的值少了：") -- 会自动补 nil
a,b,c=1,2
print(a)
print(b)
print(c)

print()

-- 函数的多返回值
--[[
在之前提到过，当函数的返回值数量比接收返回值的变量数量多的时候，多余的部分会丢弃
当用于接收返回值的变量数量更多时，多出来的变量会补 nil
]] 

-- and 和 or
-- 不仅可以连接 boolean 类型，可以连接任意类型
-- lua 中，只有 nil 和 false 才被视为假
-- lua 中，虽然没有三目运算符，但是可以使用 and 和 or 实现类似的功能
print(0 and 1)
print(true and "hello") 
print(false and "ciallo") -- 由于短路，直接返回 false
print(0 or 1)
print(true or "ciallo") -- 由于短路，直接返回 true
print()

-- 类似三目运算符
x=3
y=2
str = (x<y) and x or y 
print(str)

--[[
如果 x < y 为 true，那么 (x<y) and x 返回值为 ---> x
由于 x 不为 nil 或 false，x or y  返回值 ---> x

如果 x < y 为 false，那么 (x<y) and x 返回值 ---> (x<y)
因为 x<y 为 false，所以 x<y or y 返回值 ---> y
]]