--!strict
--!native
--!optimize 2

local MinHeapFunctions = {}

export type MinHeap = typeof(setmetatable(
	{} :: {
		size: number,
		arr: { number },
	},
	{} :: {
		__index: {
			swap: (self: MinHeap, i: number, j: number) -> MinHeap,
			sort: (self: MinHeap, i: number) -> MinHeap,
			sortUp: (self: MinHeap, i: number) -> MinHeap,
			increaseKey: (self: MinHeap, i: number, v: number) -> MinHeap,
			decreaseKey: (self: MinHeap, i: number, v: number) -> MinHeap,
			changeKey: (self: MinHeap, i: number, v: number) -> MinHeap,
			deleteKey: (self: MinHeap, i: number) -> MinHeap,
			insert: (self: MinHeap, v: number) -> MinHeap,
			getMin: (self: MinHeap) -> number,
			extractMin: (self: MinHeap) -> number,
			getMax: (self: MinHeap) -> number,
			extractMax: (self: MinHeap) -> number,
		},
	}
))

--[=[ 
@param self MinHeap
@param i number
@param j number
@return MinHeap
]=]
function MinHeapFunctions.swap(self: MinHeap, i: number, j: number): MinHeap
	local temp = self.arr[i]
	self.arr[i] = self.arr[j]
	self.arr[j] = temp
	return self
end

--[=[
@param self MinHeap
@param i number
@return MinHeap
]=]
function MinHeapFunctions.sort(self: MinHeap, i: number): MinHeap
	local least = i
	local left = 2 * i
	local right = 2 * i + 1

	if left <= self.size and self.arr[left] < self.arr[least] then
		least = left
	end

	if right <= self.size and self.arr[right] < self.arr[least] then
		least = right
	end

	if least ~= i then
		self:swap(i, least):sort(least)
	end
	return self
end

--[=[
@param self MinHeap
@param i number
@return MinHeap
]=]
function MinHeapFunctions.sortUp(self: MinHeap, i: number): MinHeap
	while i > 1 do
		local n = i // 2
		if self.arr[n] and self.arr[n] <= self.arr[i] then
			break
		end
		self:swap(i, n)
		i = n
	end
	return self
end

--[=[
@param self MinHeap
@param i number
@param v number
@return MinHeap
]=]
function MinHeapFunctions.increaseKey(self: MinHeap, i: number, v: number): MinHeap
	if not (i >= 1 and i <= self.size and self.arr[i] >= v) then
		return self
	end
	self.arr[i] = v
	self:sort(i)
	return self
end

--[=[
@param self MinHeap
@param i number
@param v number
@return MinHeap
]=]
function MinHeapFunctions.decreaseKey(self: MinHeap, i: number, v: number): MinHeap
	if not (i >= 1 and i <= self.size and self.arr[i] <= v) then
		return self
	end
	self.arr[i] = v
	self:sortUp(i)
	return self
end

--[=[
@param self MinHeap
@param i number
@param v number
@return MinHeap
]=]
function MinHeapFunctions.changeKey(self: MinHeap, i: number, v: number): MinHeap
	if not (i >= 1 and i <= self.size) then
		return self
	end
	local v2 = self.arr[i]
	if v == v2 then
		return self
	end
	self.arr[i] = v
	if v > v2 then
		self:sort(i)
	else
		self:sortUp(i)
	end
	return self
end

--[=[
@param self MinHeap
@param i number
@return MinHeap
]=]
function MinHeapFunctions.insert(self: MinHeap, v: number): MinHeap
	self.size += 1
	local index = self.size
	self.arr[index] = v
	self:sortUp(index)
	return self
end

--[=[
@param self MinHeap
@param i number
@return MinHeap
]=]
function MinHeapFunctions.deleteKey(self: MinHeap, i: number): MinHeap
	if not (i >= 1 and i <= self.size) then
		return self
	end
	self.size -= 1
	local s = self.size + 1
	if i == s then
		self.arr[i] = nil
		return self
	end
	self.arr[i] = self.arr[s]
	self.arr[s] = nil

	self:sort(i)
	self:sortUp(i)
	return self
end

--[=[
@param self MinHeap
@return number
]=]
function MinHeapFunctions.getMin(self: MinHeap): number
	assert(self.size > 0, "can't get min fo empty heap")
	return self.arr[1]
end

--[=[
@param self MinHeap
@return number
]=]
function MinHeapFunctions.extractMin(self: MinHeap): number
	assert(self.size > 0, "can't get min of empty heap")
	local root = self.arr[1]
	self.size -= 1
	if self.size == 0 then
		self.arr[1] = nil
		return root
	end
	local s = self.size + 1
	self.arr[1] = self.arr[s]
	self.arr[s] = nil
	self:sort(1)
	return root
end

--[=[
@param self MinHeap
@return number
]=]
function MinHeapFunctions.getMax(self: MinHeap): number
	assert(self.size > 0, "can't get max of empty heap")
	local maxFound = self.arr[self.size]

	for i = (self.size // 2) + 1, self.size - 1 do
		if self.arr[i] > maxFound then
			maxFound = self.arr[i]
		end
	end
	return maxFound
end

--[=[
@param self MinHeap
@return number
]=]
function MinHeapFunctions.extractMax(self: MinHeap): number
	assert(self.size > 0, "can't get max of empty heap")
	local maxFound = self.arr[self.size]
	local maxIndex = self.size

	for i = (self.size // 2) + 1, self.size - 1 do
		if self.arr[i] > maxFound then
			maxFound = self.arr[i]
			maxIndex = i
		end
	end
	self:deleteKey(maxIndex)
	return maxFound
end

return {
	--[=[
	@return MinHeap
	]=]
	new = function(): MinHeap
		return setmetatable({
			size = 0,
			arr = {},
		}, { __index = MinHeapFunctions })
	end,
}
