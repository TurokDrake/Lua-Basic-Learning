-- 字符串相关内容

-- 获取字符串的长度 使用 # 符号
-- 一个中文字符长度为 3
print("---获取字符串长度---")
str = "中"
print("一个中文字符长度为" .. #str)
str = "abc"
print("abc 的长度为" .. #str)

-- 字符串拼接
print("---字符串拼接---")
-- 方式1：使用 ..
print("下面我将展示拼接：" .. "拼接的内容")
-- 方式2：使用 string.format()，类似 C 语言
print(string.format("类似 C 语言，%d",10))

-- 字符串换行
print("---字符串换行---")
-- 方式1：使用转义字符
print("第一行\n第二行")
-- 方式2：像注释一样
print([[第一行
第二行]])

--[[
别的类型转字符串，虽然 print() 会自动将要输出的内容转字符串，
但是需要显式转化时，可以使用 tostring()
]]
a = 13
print(tostring(a))

-- 字符串的方法
str = "aBCd"
-- 转大写
print(string.upper(str))
-- 转小写
print(string.lower(str))
-- 反转字符串
print(string.reverse(str))
-- 重复字符串
print(string.rep(str,2))
-- 替换字符串的指定内容 第二个返回值是修改的内容个数/次数
print(string.gsub(str,"BC","AD"))
-- 字符串转 ASCII 码
print(string.byte(str,2))
a =string.byte(str,2)
-- ASCII 码转字符串
print(string.char(a))