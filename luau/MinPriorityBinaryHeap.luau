--!strict
--!native
--!optimize 2

local MinPriorityBinaryHeapFunctions = {}

type HeapElement = { priority: number, value: any }

export type MinPriorityBinaryHeap = typeof(setmetatable(
	{} :: {
		size: number,
		arr: { HeapElement },
	},
	{} :: {
		__index: {
			swap: (self: MinPriorityBinaryHeap, i: number, j: number) -> MinPriorityBinaryHeap,
			sort: (self: MinPriorityBinaryHeap, i: number) -> MinPriorityBinaryHeap,
			sortUp: (self: MinPriorityBinaryHeap, i: number) -> MinPriorityBinaryHeap,
			increaseKey: (self: MinPriorityBinaryHeap, i: number, v: number) -> MinPriorityBinaryHeap,
			decreaseKey: (self: MinPriorityBinaryHeap, i: number, v: number) -> MinPriorityBinaryHeap,
			changeKey: (self: MinPriorityBinaryHeap, i: number, v: number) -> MinPriorityBinaryHeap,
			deleteKey: (self: MinPriorityBinaryHeap, i: number) -> MinPriorityBinaryHeap,
			insert: (self: MinPriorityBinaryHeap, v: number, value: any) -> MinPriorityBinaryHeap,
			getMin: (self: MinPriorityBinaryHeap) -> HeapElement,
			extractMin: (self: MinPriorityBinaryHeap) -> HeapElement,
			getMax: (self: MinPriorityBinaryHeap) -> HeapElement,
			extractMax: (self: MinPriorityBinaryHeap) -> HeapElement,
		},
	}
))

--[=[ 
@param self MinPriorityBinaryHeap
@param i number
@param j number
@return MinPriorityBinaryHeap
]=]
function MinPriorityBinaryHeapFunctions.swap(self: MinPriorityBinaryHeap, i: number, j: number): MinPriorityBinaryHeap
	assert(i >= 1 and i <= self.size and j >= 1 and j <= self.size, "can't swap an index that doesn't exist")
	if i == j then
		return self
	end
	local temp = self.arr[i]
	self.arr[i] = self.arr[j]
	self.arr[j] = temp
	return self
end

--[=[
@param self MinPriorityBinaryHeap
@param i number
@return MinPriorityBinaryHeap
]=]
function MinPriorityBinaryHeapFunctions.sort(self: MinPriorityBinaryHeap, i: number): MinPriorityBinaryHeap
	assert(i >= 1 and i <= self.size, "can't sort from nonexistent index")
	local least = i
	local left = 2 * i
	local right = 2 * i + 1

	if left <= self.size and self.arr[left].priority < self.arr[least].priority then
		least = left
	end

	if right <= self.size and self.arr[right].priority < self.arr[least].priority then
		least = right
	end

	if least ~= i then
		self:swap(i, least):sort(least)
	end
	return self
end

--[=[
@param self MinPriorityBinaryHeap
@param i number
@return MinPriorityBinaryHeap
]=]
function MinPriorityBinaryHeapFunctions.sortUp(self: MinPriorityBinaryHeap, i: number): MinPriorityBinaryHeap
	assert(i >= 1 and i <= self.size, "can't sort from nonexistent index")
	while i > 1 do
		local n = i // 2
		if self.arr[n] and self.arr[n].priority <= self.arr[i].priority then
			break
		end
		self:swap(i, n)
		i = n
	end
	return self
end

--[=[
@param self MinPriorityBinaryHeap
@param i number
@param v number
@return MinPriorityBinaryHeap
]=]
function MinPriorityBinaryHeapFunctions.increaseKey(
	self: MinPriorityBinaryHeap,
	i: number,
	v: number
): MinPriorityBinaryHeap
	assert(i >= 1 and i <= self.size and self.arr[i].priority <= v, "increaseKey failed")
	self.arr[i].priority = v
	self:sort(i)
	return self
end

--[=[
@param self MinPriorityBinaryHeap
@param i number
@param v number
@return MinPriorityBinaryHeap
]=]
function MinPriorityBinaryHeapFunctions.decreaseKey(
	self: MinPriorityBinaryHeap,
	i: number,
	v: number
): MinPriorityBinaryHeap
	assert(i >= 1 and i <= self.size and self.arr[i].priority >= v, "decreaseKey failed")
	self.arr[i].priority = v
	self:sortUp(i)
	return self
end

--[=[
@param self MinPriorityBinaryHeap
@param i number
@param v number
@return MinPriorityBinaryHeap
]=]
function MinPriorityBinaryHeapFunctions.changeKey(
	self: MinPriorityBinaryHeap,
	i: number,
	v: number
): MinPriorityBinaryHeap
	assert(i >= 1 and i <= self.size, "changeKey failed")
	local v2 = self.arr[i].priority
	if v == v2 then
		return self
	end
	self.arr[i].priority = v
	if v > v2 then
		self:sort(i)
	else
		self:sortUp(i)
	end
	return self
end

--[=[
@param self MinPriorityBinaryHeap
@param i number
@return MinPriorityBinaryHeap
]=]
function MinPriorityBinaryHeapFunctions.insert(
	self: MinPriorityBinaryHeap,
	v: number,
	value: any
): MinPriorityBinaryHeap
	self.size += 1
	local index = self.size
	self.arr[index] = { priority = v, value = value }
	self:sortUp(index)
	return self
end

--[=[
@param self MinPriorityBinaryHeap
@param i number
@return MinPriorityBinaryHeap
]=]
function MinPriorityBinaryHeapFunctions.deleteKey(self: MinPriorityBinaryHeap, i: number): MinPriorityBinaryHeap
	assert(i >= 1 and i <= self.size, "deleteKey failed")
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
@param self MinPriorityBinaryHeap
@return number
]=]
function MinPriorityBinaryHeapFunctions.getMin(self: MinPriorityBinaryHeap): HeapElement
	assert(self.size > 0, "can't get min of empty heap")
	return self.arr[1]
end

--[=[
@param self MinPriorityBinaryHeap
@return number
]=]
function MinPriorityBinaryHeapFunctions.extractMin(self: MinPriorityBinaryHeap): HeapElement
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
@param self MinPriorityBinaryHeap
@return number
]=]
function MinPriorityBinaryHeapFunctions.getMax(self: MinPriorityBinaryHeap): HeapElement
	assert(self.size > 0, "can't get max of empty heap")
	local maxFound = self.arr[self.size]

	for i = (self.size // 2) + 1, self.size - 1 do
		if self.arr[i].priority > maxFound.priority then
			maxFound = self.arr[i]
		end
	end
	return maxFound
end

--[=[
@param self MinPriorityBinaryHeap
@return number
]=]
function MinPriorityBinaryHeapFunctions.extractMax(self: MinPriorityBinaryHeap): HeapElement
	assert(self.size > 0, "can't get max of empty heap")
	local maxFound = self.arr[self.size]
	local maxIndex = self.size

	for i = (self.size // 2) + 1, self.size - 1 do
		if self.arr[i].priority > maxFound.priority then
			maxFound = self.arr[i]
			maxIndex = i
		end
	end
	self:deleteKey(maxIndex)
	return maxFound
end

return {
	--[=[
	@return MinPriorityBinaryHeap
	]=]
	new = function(): MinPriorityBinaryHeap
		return setmetatable({
			size = 0,
			arr = {},
		}, { __index = MinPriorityBinaryHeapFunctions })
	end,
}
