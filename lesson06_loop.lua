print("------循环语句------")

-- while 循环，语法是 while 条件 do ... end
-- do while 循环在 lua 中有点不一样，语法是 repeat ... until 退出条件
-- for 循环在 lua 中有些不一样，增量可以不设置也可以自定义，条件是一个数字

print("while 循环")
a =1
while a<5 do
	print(a)
	a=a+1
end

print("do while 循环")
a =1
repeat
	print(a)
	a=a+1
until a>5

print("for 循环")
for i=1,5 do -- i=1 是赋予初值；5 是条件，当 i 大于 5 时退出循环；lua 中如果没有自定义增量，默认为 1
	print(i)
end
print("------")

for i=1,5,2 do -- 2 是自定义增量（变化量）
	print(i)
end
print("------")

for i=10,1,-2 do -- 设置为负数时，会自减
	print(i)
end