while game.PlaceId == 0 do task.wait() end --AE
local target = ({
	[5104202731] = "https://vampauth.com/v1/loaders/e90a262b6d7618842c3a06f8096e58cb.lua",
	[4637668954] = "https://vampauth.com/v1/loaders/6487cf9f2df03a580d06d204b0436fd2.lua",
	[891852901] = "https://vampauth.com/v1/loaders/6e3ceeaf4129ecae5ac0cbf125308aaa.lua",
	[94539932414164] = "https://vampauth.com/v1/loaders/91b6d385a3f45d4274b3bf6434b4c894.lua",
	[2418863943] = "https://vampauth.com/v1/loaders/5547a04c020933863778bb683b29e371.lua",
})[game.PlaceId]
if not target then return end

local ok, src = pcall(function() return game:HttpGet(target) end)
if (not ok or not src or src == "") and request then
	ok, src = pcall(request, { Url = target, Method = "GET" })
	src = ok and type(src) == "table" and src.Body
end
if ok and type(src) == "string" and src ~= "" then
	local compiled, fn = pcall(loadstring, src)
	if compiled and fn then return fn(...) end
end
