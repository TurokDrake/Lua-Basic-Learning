print("-----面向对象-----")
--[[
	lua 中的面向对象由我们自己实现
	主要使用 table 和 meta table 实现
]]

print("-----封装-----")
-- 声明一个所谓的基类（本质上还是表）
Object={
	id=6 -- 一个元素（成员变量）
}

-- 添加一个所谓的方法（成员方法）
function  Object:Test()
	print(self.id,"哎哟你干嘛~")
end

-- 类似构造方法
function Object:new()
	-- 创建一个新对象并返回，这个新对象也是一个 table 类型
	local obj = {}
	-- 这个新对象是 Object 的，应具备 Object 的元素
	self.__index= self -- 令元表的 __index 指向自己，这样的话子表就能访问元表中的元素了
	setmetatable(obj,self) -- self 即 Object，建立起元表关系（设置元表）
	return obj
end

-- 实例化一个所谓的对象
test1=Object:new()
print("test1 的 id 为：",test1.id)
-- 调用方法
test1:Test()
print()
-- 修改值
test1.id=5
print("修改值后，test1 的 id 为：",test1.id)
print("修改值后，Object 中的 id 为：",Object.id)
print("直接修改 test1.id 的值，并不会影响 Object.id 的值 :)")
print()


print("-----继承-----")
-- 创建一个继承 Object，名为 className 的类
function Object:subclass(className)
	-- 使用大 G 表创建一个类（表），这个表是全局变量
	_G[className]={}
	local obj = _G[className] 
	-- 这里让 Object 的 __index 还是指向自己，好让名为 className 的表能够访问 Object 表的内容
	self.__index=self
	obj.base = self -- 继承时，让这个类的 base 指向 self
	setmetatable(obj,self)
end

Object:subclass("Dick")

local dick1=Dick:new()
--[[
过程：首先 Object:subclass("Dick") 中，创建了一个名为 Dick 的表，
Object 的 __index 指向的是 Object 自己本身这个表，Dick 的元表是 Object，
然后 Dick:new() 中，创建了一个表 obj，Dick 的 __index 指向的是 Dick 自己本身这个表，
表 obj 的元表是 Dick，最后返回出的 obj 被 dick1 接收。]]
print("dick1 的 id 是：",dick1.id)
print()

print("-----多态-----")
-- 相同方法，子类有不同的执行逻辑
Object:subclass("GameObject")
GameObject.posX=0
GameObject.posY=0
function  GameObject:Move()
	self.posX=self.posX+1
	self.posY=self.posY+1
	print(self.posX)
	print(self.posY)
end

GameObject:subclass("Player")
function Player:Move()
	self.base.Move(self)
end

local p1 = Player:new()
p1:Move()
p1:Move()

local p2=Player:new()
p2:Move()

--[[
	这一块比较复杂，在多态这一块内容中，我首先创建了 GameObject 类，其继承 Object 类。
	GameObject 类中有两个成员变量和一个成员方法。
	然后创建了 Player 类，其继承 GameObject 类。
	Player 也实现了 Move 方法，也可以继承父类 GameObject 的 Move 方法逻辑。
	
	按顺序推一遍，
	1. Object:subclass("GameObject")创建了一个名为 GameObject 的空表，然后令 Object.__index
	指向自己，为名为 GameObject 的空表创建了一个新元素——base，这个新元素就是 Object，表示
	Object 是 GameObject 的基，然后再设置 Object 为名为 GameObject 的空表的元表；
	2. 为 GameObject 这个表添加了 posX 和 posY 两个元素和一个 Move()方法。
	3. GameObject:subclass("Player")创建了一个名为 Player 的空表，然后令 GameObject.__index
	指向自己，为名为 Player 的空表创建了一个新元素——base，这个新元素就是 GameObject，表示
	GameObject 是 Player 的基，然后再设置 GameObject 为名为 Player 的空表的元表；
	4. Player 中也实现了一个 Move()方法，在这个方法里继承了 GameObject 中的 Move()方法。
	self.base.Move(self)和self.base:Move()不同，前者才能正确地将 self 传入 Move 方法，执行者
	是 Player 的对象；后者传入的是 self.base，是 Player 的 base，即 GameObject，后者调用时修改
	的是 GameObject 表里的内容。
	5. self.base.Move(self) 将 Player 的对象传入 Move()方法后，执行时会创建属于 Player 的对象的
	posX 和 posY，修改也是修改具体的对象。
--]]