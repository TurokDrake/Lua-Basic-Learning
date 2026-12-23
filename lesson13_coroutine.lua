--[[
协程——协同程序
lua 中，协程实际上类似 c# 的线程
创建、运行、挂起、状态
]]

-- 一、协程的创建
print("协程的创建：")
-- 方式 1：
-- 使用 coroutine.create(方法)
function Routine1()
	print("Here is routine1.")
end
co1 = coroutine.create(Routine1)
-- 该方式创建的协程是 thread 类型的
print(co1)
print(type(co1))
print()

-- 方式 2：
-- 使用 coroutine.wrap(方法)
-- 这种方式创建的协程返回的是 function 类型的
function Routine2()
	print("Here is routine2.")
end
co2=coroutine.wrap(Routine2)
print(co2)
print(type(co2))
print()

-- 二、协程的运行
print("-----协程的运行-----")
-- 方式 1：对应使用 coroutine.create(方法)
-- coroutine.resume(thread)
coroutine.resume(co1)
-- coroutine.resume(co2) 这种方式只能调用 thread，不能调用 function

-- 方式 2：对应 coroutine.wrap(方法)
co2()
-- co1() thread 不能这样调用
print()

-- 三、协程的挂起
print("-----协程的挂起-----")
function Routine3()
	local i =0
	while true do
		print(i)
		i=i+1
		-- 查看协程状态
		print(coroutine.status(co3))
		print(coroutine.running()) -- coroutine.running()第一个返回值是正在运行的线程，第二个返回值是一个布尔值，表示这个线程是否是主线程
		-- 使用 coroutine.yield()挂起
		coroutine.yield(i,"鸡你太美")
	end
end

co3=coroutine.create(Routine3) -- 使用第一种方式创建协程，co3 是 thread 类型的
-- 这个协程函数中有挂起操作，意味着我每执行 1 次就会挂起，直到我再次执行
-- 挂起时，临时变量还在
isOK,temp,str = coroutine.resume(co3) -- 第一次挂起
print(isOK,temp,str)
isOK,temp,str = coroutine.resume(co3) -- 第二次挂起
print(isOK,temp,str)
isOK,temp,str = coroutine.resume(co3) -- 第三次挂起
print(isOK,temp,str)
--[[
协程挂起可以有返回值，使用 coroutine.create()创建的协程，
使用 coroutine.resume()执行，执行后可以接收返回的结果，
第一个返回值是协程是否正常运行，boolean
第二个返回值是在函数里返回的值
]] 

co4,str=coroutine.wrap(Routine3) -- 使用第二种方式创建协程
temp,str=co4()
print(temp,str) -- 返回值只有 yield 返回的内容
temp,str=co4()
print(temp,str)
print()

-- 四、协程的状态
--[[
获取协程的状态：coroutine.status(协程) ps: 不能用 function 作为参数
协程的状态有：dead, running, suspended, normal --> 激活了但是不在运行
也可以使用 coroutine.running(thread) 获取状态
]]

print("co1的状态：",coroutine.status(co1))
print("co3的状态：",coroutine.status(co3))



