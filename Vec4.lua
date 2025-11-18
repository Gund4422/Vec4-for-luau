local Vec4 = {}
Vec4.__index = Vec4

function Vec4.new(x,y,z,w)
	return setmetatable({x=x or 0,y=y or 0,z=z or 0,w=w or 0}, Vec4)
end

function Vec4.__add(a,b)
	return Vec4.new(a.x+b.x, a.y+b.y, a.z+b.z, a.w+b.w)
end

function Vec4.__sub(a,b)
	return Vec4.new(a.x-b.x, a.y-b.y, a.z-b.z, a.w-b.w)
end

function Vec4.__mul(a,b)
	if type(a)=="number" then
		return Vec4.new(a*b.x,a*b.y,a*b.z,a*b.w)
	elseif type(b)=="number" then
		return Vec4.new(a.x*b,a.y*b,a.z*b,a.w*b)
	end
	error("Vec4 multiplication must be scalar")
end

function Vec4:Dot(v)
	return self.x*v.x + self.y*v.y + self.z*v.z + self.w*v.w
end

function Vec4:Magnitude()
	return math.sqrt(self:Dot(self))
end

function Vec4:Unit()
	local m = self:Magnitude()
	if m == 0 then return Vec4.new(0,0,0,0) end
	return self * (1/m)
end

return Vec4
