local aho = require("../src/aho")
function t()
	return os.clock()
end
function rand(n: number): string
	local s = table.create(n)
	for i = 1, n do
		s[i] = string.char(math.random(97,122))
	end
	return table.concat(s)
end
math.randomseed(0)
local N = 5000
local TEXT = rand(100000)
local ac = aho.new()
local ts = t()
for i=1,N do
	ac:add(rand(5), i)
end
print("add:", t()-ts)
ts = t()
ac:build()
print("build:", t()-ts)
ts = t()
local r = ac:query(TEXT)
print("query:", t()-ts, "matches:", #r)