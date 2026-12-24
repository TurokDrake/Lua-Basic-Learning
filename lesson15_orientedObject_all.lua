-- 本脚本仅作为面向对象的实现的总结
-- 面向对象，封装、继承和多态

-- 基类，万物之父
Object = {
	id = 0
}

-- 实现封装
function Object:new()
	local obj = {} -- 新的表
	self.__index=self -- 让元表的 __index 指向自己
	setmetatable(obj,self) -- 设置元表，obj 找不到指定元素时会在 Object 中找
	return obj
end

-- 实现继承
function Object:subclass(className)
	-- 并不存在一个名为 className 的表，可以在 _G 中创建
	_G[className]={}
	local obj = _G[className]
	self.__index=self
	obj.base=self
	setmetatable(obj,self)
end

-- 示例
Object:subclass("GameObject")
GameObject.posX=0
GameObject.posY=0
function GameObject:Move()
	self.posX=self.posX+1
	self.posY=self.posY+1
end

GameObject:subclass("Player")
function Player:Move()
	self.base.Move(self)
end

local p1 = Player:new()
print(p1.posX,p1.posY)
p1:Move()
print(p1.posX,p1.posY)

local p2 = Player:new()
print(p2.posX,p2.posY)
p2:Move()
print(p2.posX,p2.posY)