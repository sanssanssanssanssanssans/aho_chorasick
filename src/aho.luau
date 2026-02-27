local Aho = {}
Aho.__index = Aho
export type Node = {
	next: { [string]: number },
	fail: number,
	output: { any },
}
export type AhoInstance = typeof(setmetatable({} :: {
	trie: { Node },
	built: boolean,
}, Aho))
local function new_node(): Node
	local node: Node = {
		next = {} :: { [string]: number },
		fail = 1,
		output = {},
	}
	return node
end
function Aho.new(): AhoInstance
	local self = setmetatable({
		trie = { new_node() } :: { Node },
		built = false,
	}, Aho)
	return self
end
function Aho:add(pattern: string, value: any)
	assert(not self.built, "Cannot add after build!")
	local v = 1
	for i = 1, #pattern do
		local ch = string.sub(pattern, i, i)
		local nxt = self.trie[v].next
		local idx = nxt[ch]
		if not idx then
			table.insert(self.trie, new_node())
			idx = #self.trie
			nxt[ch] = idx
		end
		v = idx
	end
	table.insert(self.trie[v].output, value)
end
function Aho:build()
	local q: { number } = {}
	local qi = 1
	for ch, u in pairs(self.trie[1].next) do
		self.trie[u].fail = 1
		table.insert(q, u)
	end
	while qi <= #q do
		local v = q[qi]
		qi += 1
		for ch, u in pairs(self.trie[v].next) do
			local f = self.trie[v].fail
			while f ~= 1 and not self.trie[f].next[ch] do
				f = self.trie[f].fail
			end
			local link = self.trie[f].next[ch]
			if link then
				self.trie[u].fail = link
			else
				self.trie[u].fail = 1
			end
			local out_src = self.trie[self.trie[u].fail].output
			for _, val in ipairs(out_src) do
				table.insert(self.trie[u].output, val)
			end
			table.insert(q, u)
		end
	end
	self.built = true
end
function Aho:query(text: string)
	assert(self.built, "Call build() before query()")
	local res = {}
	local v = 1
	local pos = 0
	for i = 1, #text do
		pos += 1
		local ch = string.sub(text, i, i)
		while v ~= 1 and not self.trie[v].next[ch] do
			v = self.trie[v].fail
		end
		local nxt = self.trie[v].next[ch]
		if nxt then
			v = nxt
		end
		for _, val in ipairs(self.trie[v].output) do
			table.insert(res, {
				index = pos,
				value = val,
			})
		end
	end
	return res
end
return Aho