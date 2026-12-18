-- 简单的 4 种变量类型
-- nil, number, string, boolean

-- 复杂数据类型
-- function 函数，table 表，userdata 数据结构，thread 协同程序

-- lua 中变量不需要显示声明类型，会根据值自动确定类型

-- nil 相当于 null
print("------nil------")
a = nil
print(a)

-- number 是数字，包括整数、浮点数
print("------number------")
a = 1
print(a)
a = 1.2
print(a)

-- string 是字符串，单引号和双引号都是字符串
print("------string------")
a = "鸡你太美"
print(a)
a = '坤坤'
print(a)

-- boolean 是布尔值
print("------boolean------")
a = true
print(a)
a = false
print(a)

-- type() 函数可以获取类型，其返回值是 string 类型
print("------------")
a = 12
print(type(a))
print("type()函数的返回值类型是:",type(type(a)))

-- 没有赋予初始值的变量的类型是 nil
print("------------")
print("没有赋予初始值的变量的类型是:",type(b))
