--[[
迭代器遍历
两种方式：1. ipairs；2. pairs
方式 1：只能从索引 1 开始遍历，遍历索引连续的元素
方式 2：可以遍历所有值、键，包括自定义索引的元素
--]] 

a = {[0]="代号0",1,2,3,[-1]="代号-1",[4]=4,[6]=6}

print("方式 1：使用 ipairs 遍历")
for i,k in ipairs(a) do
	print("键：" .. i .. ";" .. "值：" .. k)
end
-- 该方式只能从索引 1 开始遍历，遍历索引连续的元素

print()

print("方式 1：只遍历键")
for i in ipairs(a) do
	print("键：" .. i)
end

print()

print("方式 2：使用 pairs 遍历")
for i,v in pairs(a) do
	print("键：" .. i .. ";" .. "值：" .. v)
end
-- 该方式能遍历所有元素，包括自定义索引的元素

print()

print("方式 2：只遍历键")
for i in pairs(a) do
	print("键：" .. i)
end
