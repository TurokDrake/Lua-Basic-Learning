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
