print("------函数------")
-- 声明的方式
-- 方式1 
--[[
function 函数名()
	...
end
]]

-- 方式2
--[[
a = function()
	...
end
]]

-- PS: 函数需要声明之后才能调用，即函数声明语句要写好后才能调用函数，通过“函数名()”调用
-- PS: 注意变量的作用域，函数体内声明的变量默认是全局变量

print("------无参无返回值函数------")
-- 第一种方式
function F1()
	print("函数 F1")
end
-- 调用
F1()

-- 第二种方式
F2 = function ()
	print("函数 F2")
end
-- 调用
F2()


print("------有参数函数------")
-- 有参数函数，参数无需添加类型
-- 调用时，如果函数内部执行的逻辑中，做了不支持传入的参数类型的事情，会报错
-- 调用时，如果传入参数个数和函数参数数量不匹配，会自动置为 nil
F3 = function (a,b)
	print(a)
	print(b)
end
F3("heloo")


print("------有返回值函数------")
-- 有返回值的函数在函数体内写 return 即可
-- 函数可以有多个返回值，此时可以写 return v1,v2,v3,...
-- 可以声明变量接收返回值
-- 如果用于接收返回值的变量个数 小于 函数的返回值个数，那么多余的返回值会丢弃
-- 如果用于接收返回值的变量个数 大于 函数的返回值个数，那么多的变量会是默认值 nil
function F4( )
	a = 15
	b=true
	c="sss"
	return a,b,c
end

x,y,z,delta=F4()
print(x)
print(y)
print(z)
print(delta)


print("------函数的类型------")
-- 函数的类型就是 function
print(type(F1))


print("------函数的重载------")
-- lua 中不支持函数重载，默认调用最后一个声明的同名函数
-- 下面的两个函数，调用时执行的是后者,不会执行第一个
function F6()
	print("鸡你太美")
end
function F6(str)
	print(str)
end
F6()


print("------变长参数------")
function F7( ... ) -- ... 就是变长参数
	-- 首先需要用一个表获取存入的参数
	arg = {...}
	for i=1,#arg do -- #arg 获取表长度
		print(arg[i]) -- 打印表的第 i 个元素
	end
end
F7(1,"鸡你太美",true,18,19)

print("------函数嵌套------")
function F8()
	return function()
		print("鸡你太美")
	end
end

f9=F8()
f9()

-- 闭包
function f10(e)
	return function(f)
		return e+f
	end
end

-- 由于这个函数中使用到了外层函数的参数，改变了 e 的生命周期

