print("-----垃圾回收-----")
-- 关键字 collectgarbage
-- collectgarbage()
-- 如果传入 "count"，会返回占用的总内存，单位是 Kbytes，乘以 1024 就是 byte
print(collectgarbage("count"))

-- 如果传入 "collect"，进行一次完整的垃圾回收过程
-- 如果传入 "step"，进行一步垃圾回收
collectgarbage("collect")

print(collectgarbage("count"))