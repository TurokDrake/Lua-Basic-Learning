--[[
本节内容——元表
包括1.元表的概念，2.设置元表，3.元表的特定操作等内容
--]]

print("-----元表的概念-----")
--[[
任何 table 类型的变量都可以作为另一个 table 类型的变量的 元表；
元表 有点像基类。

如果 表A 是 表A_SON 的元表，
那么在 表A_SON 执行特定操作时，会执行元表 A 的内容。
--]]
print()

print("-----设置元表-----")
-- 声明两张表
myTable={} -- 我的表
meta={} -- 元表
print("设置元表，使用setmetatable(table,metatable)，第一个参数是表，第二个参数是该表的元表")
setmetatable(myTable,meta)
print()

print("-----获取元表-----")
print(getmetatable(myTable))
print()

print("-----特定操作-----")
print("-----特定操作——__tostring-----")
--[[
__tostring 是元方法，是一个方法；
当表作为字符串使用时，__tostring 会被调用；
在调用 __tostring 方法时，会自动将子表作为第一个参数传入。
这个例子中，打印 myTable2 时，如果元表中没有 __tostring，就会打印 table: 编号；
如果有  __tostring，就会打印  __tostring 的逻辑。
]]
myTable2={
	name="cxk"

} -- 我的表
meta2={
	__tostring= function(t)
		return t.name
	end
} -- 元表

setmetatable(myTable2,meta2)
print(myTable2)
print()

print("-----特定操作——__call-----")
--[[
__call 是一个元方法，也是一个方法；
当表作为方法使用时，会调用这个表的元表中定义的 __call 方法；
当 _call 使用传入的参数时，默认第一个传入的参数是表本身，第二个开始才是其他参数]]
myTable3={
	name="cxk"

} -- 我的表
meta3={
	__tostring= function(t)
		return t.name
	end,
	__call=function(a,b)
		print("第一个参数：",a)
		print("第二个参数：",b)
	end
} -- 元表

setmetatable(myTable3,meta3)
myTable3("坤坤") -- 这里第一个参数之所以是 cxk，是因为 meta3 表里还有 __tostring 元方法
print()

print("-----特定操作——运算符重载-----")
--[[
可以重载算术运算符和条件运算符；
注意，重载条件运算符时，参与运算的两个表需要设置同一个表为元表
算术运算符有 __add(+)，__sub(-)，__mul(*), __div(/), __mod（取余,%）, __pow(^) 等等
比较运算符有 __eq(equal,==), __lt(less than,<), __le(less equal,<=)
拼接 __concat(..)
]]
table4={
	age=20
}
table5={
	age=20
}
meta4={
	__tostring= function(t)
		return t.name
	end,
	__call=function(a,b)
		print("第一个参数：",a)
		print("第二个参数：",b)
	end,
	__add =function(a,b)
		return a.age+ b.age
	end,
	__eq=function(a,b)
		return a.age==b.age
	end

}

setmetatable(table4,meta4)
print(table4+table5) -- 算术运算不必设置同一个元表，lua 会从这两个表中找到定义了 __Add 的元表
setmetatable(table5,meta4)
print(table4==table5) -- 条件运算需要设置同一个元表
print()

print("-----特定操作——__index 和 __newindex-----")
--[[
当子表中没有找到要使用的元素时，会去元表的 __index 指向的表找；
__index 指向的表可以是元表本身。
__index 的声明建议写在表外，尤其是在 __index 指向的表是自己的时候。
__index 的查找可以一层一层往上找，找元表的 __index 指向的表
]]
meta6={
	age=1,
	__index={age=100}
}

t6={

}

setmetatable(t6,meta6)
print(rawget(t6,"age")) -- rawget()只从自己这张表找指定元素
print(t6.age) -- 打印的是 100，而不是 1
print()

--[[
当子表中给一个原本不存在的元素赋值时，这个元素不会自动添加到子表中，
而是添加到子表的元表的 __newindex 指向的表中
]]
meta7={

}
meta7.__newindex={}
t7={

}
setmetatable(t7,meta7)
print("打印 t7 中不存在的元素age：",t7.age)
-- 赋值
t7.age=18
-- 如果 meta7.__newindex={} 未声明，打印结果是 18
-- 这个声明后，打印结果是 nil
print("打印 t7 中刚声明并赋值的元素age：",t7.age)

print("打印 meta7 的 __newindex 指的表中的元素age：",meta7.__newindex.age)

-- rawset()会忽略元表的__newindex指向的表，直接在本身这张表加元素
rawset(t7,"name","cxk")
print(t7.name)