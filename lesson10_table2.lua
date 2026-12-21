--[[
字典
字典的本质也是 table
本节内容：字典的声明、字典的增删查改、字典的遍历
--]]

-- 字典的声明
--[[

{ [键] = 值，...... }，lua 中，键和值的类型随意

--]]
dic = {["Man"]="What can I say",["哎哟"]="你干嘛",["一生一世"]=520}

-- 字典的增删查改
print("获取字典的元素:")
-- 方式 1：字典[键]
print("方式 1：",dic["Man"])
-- 方式 2：字典.键 <-- 类似 c# 访问成员变量
print("方式 2：",dic.Man)

print()

print("修改元素:")
print("修改前：",dic["一生一世"])
dic["一生一世"]= "永不离弃"
print("修改后：",dic["一生一世"])

print()

print("增加新元素:")
print("增加前：",dic["鸡你太美"])
dic["鸡你太美"]="看一眼就爆炸"
print("增加后：",dic["鸡你太美"])

print()

-- 只是置空
print("删除元素:")
print("删除前：",dic["鸡你太美"])
dic["鸡你太美"]=nil
print("删除后：",dic["鸡你太美"])

print()

-- 字典的遍历
print("字典的遍历：")
-- 字典不能用 ipairs 遍历，因为字典的键一般不是连续数字
-- 但是 ipairs 又只能遍历连续的索引
-- 字典只能用 pairs 遍历
for key,value in pairs(dic) do
	print("键："..key.."值："..value)
end

print()

-- 也可以只遍历键
for key in pairs(dic) do
	print("键："..key)
end

print()

--[[
类
lua 中没有类，没有面向对象的概念
自己实现的类似 class 的类型其实本质上是表
本节内容：如何声明所谓的“类”、如何声明“类的成员”、“.”和“:”、"self"关键字
--]]

-- 声明 “类”，本质是表
CXK={
	-- 变量声明
	sex=true,
	age=18,

	Sing = function ( ) -- 方法声明的方式 1：在表里声明
		print("全民制作人大家好！")
	end,

	Dance = function( )
		--[[
		在“类”（表）里面，如果要使用表中的成员，
		应该使用 类名.成员 显示使用，否则使用的是新的公共变量
		当悬浮成员时，可以看到前面有个 field，表示是字段
		--]]
		print("我喜欢跳舞！今年" .. CXK.age .. "岁了")
	end,

	Rap = function(self)
		print("我的性别是:")
		print(self.sex)
	end
}

-- 变量也可以在表外新增加
CXK.name = "坤坤"
print(CXK.name)

print()

-- 方法声明的方式 2：在表外声明
CXK.PlayBasketball = function(self)
	print(self.name)
	print("我喜欢打篮球！")
end

-- 方法声明的方式 3：在表外声明
function  CXK.Introduce( )
	print("我是坤坤！")
end

-- 方法调用
CXK.Introduce()

print()

CXK.Sing()

print()

CXK.Dance()

print()

-- 冒号调用，表示将自己（调用对象）作为第一个参数传入方法
CXK:Rap()

print()

CXK.PlayBasketball(CXK)

print()

--[[
表的公共操作
插入表、排序、移除、拼接
]]

-- 插入
t1={{id=1,name="1号"},{id=2,name="2号"}}
t2={id=3,name="3号"}

-- 插入前
print("插入前表t1的长度：",#t1)
-- 插入后
table.insert(t1,t2)
print("插入后表t1的长度：",#t1)
print(t1[3].name)

print()

-- 删除
-- 如果只传入了一个参数，那么这个参数是要执行删除操作的表
-- 此时会删除表最后一个参数
print("删除前表t1的长度：",#t1)
table.remove(t1)
print("删除后表t1的长度：",#t1)
print("表t1最后一个元素是：",t1[#t1].name)
print()

-- 第二种方式，能删除指定元素
print("删除前表t1的长度：",#t1)
table.remove(t1,2)
print("删除后表t1的长度：",#t1)
print()

-- 排序
-- 升序
test1={9,5,2,7,6,7}
print("排序前：")
for k,v in pairs(test1) do
	print(v)
end
table.sort( test1 )
print("排序后：")
for k,v in pairs(test1) do
	print(v)
end

-- 降序
-- 第二个参数是一个方法
-- 如果返回值为 true 表示 a 要排在 b 前面
-- 如果返回值为 false 表示 b 要排在 a 前面
table.sort( test1, function(a,b)
	if a>b then
		return true
	end
end )
print("降序排序后：")
for k,v in pairs(test1) do
	print(v)
end
print()

-- 拼接
-- 只能拼接 string，number
test2 ={"鸡你太美","520","ikun",666}
str=table.concat( test2, ";")
print(str)