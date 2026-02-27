local aho = require("../src/aho")

function expect(cond : boolean, msg: string)
    if not cond then
        error("Test is failed idiot haha "..msg,2)
    end    
end

function basic()
    local ac = aho.new()
    ac:add("he", "he")
    ac:add("she", "she")
    ac:add("hers", "hers")
    ac:add("his", "his")
    ac:build()

    local res = ac:query("ushers")
    expect(#res > 0, "no matches found ㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗ")
    
    local find = {}
    for _, r in ipairs(res) do
        find[r.value] = true
    end

    expect(find["he"], "i miss he..")
    expect(find["she"], "i miss she..")
    expect(find["hers"], "i miss her..")
end

function multiple()
    local ac = aho.new()
    ac:add("a", "a")
    ac:add("aa", "aa")
    ac:build()

    local ret = ac:query("aa")
    expect(#ret >= 3, "expected overlapping match ㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗ")
end

function nomat()
    local ac = aho.new()
    ac:add("abc", 1)
    ac:build()

    local ret = ac:query("zzz")
    expect(#ret == 0, "unexpected match ㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗ")
end

function add_after()
    local ac = aho.new() 
    ac:add("abc", 1)
    ac:build()

    local ok = pcall(function()
        ac:add("def", 2)
    end)

    expect(not ok, "add after build should fail fuck ㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗㅗ")
end

local tests = {
    basic,
    multiple,
    nomat,
    add_after
}

for i,t in ipairs(tests) do
    t()
    print(("test %d passed"):format(i))
end

print("All tests pass yay!!!!!!!")