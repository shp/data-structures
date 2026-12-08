--!strict
--!native
--!optimize 2

local MaxBinaryHeapFunctions = {}

export type MaxBinaryHeap = typeof(setmetatable(
	{} :: {
		size: number,
		arr: { number },
	},
	{} :: {
		__index: {
			swap: (self: MaxBinaryHeap, i: number, j: number) -> MaxBinaryHeap,
			sort: (self: MaxBinaryHeap, i: number) -> MaxBinaryHeap,
			sortUp: (self: MaxBinaryHeap, i: number) -> MaxBinaryHeap,
			increaseKey: (self: MaxBinaryHeap, i: number, v: number) -> MaxBinaryHeap,
			decreaseKey: (self: MaxBinaryHeap, i: number, v: number) -> MaxBinaryHeap,
			changeKey: (self: MaxBinaryHeap, i: number, v: number) -> MaxBinaryHeap,
			deleteKey: (self: MaxBinaryHeap, i: number) -> MaxBinaryHeap,
			insert: (self: MaxBinaryHeap, v: number) -> MaxBinaryHeap,
			getMin: (self: MaxBinaryHeap) -> number,
			extractMin: (self: MaxBinaryHeap) -> number,
			getMax: (self: MaxBinaryHeap) -> number,
			extractMax: (self: MaxBinaryHeap) -> number,
		},
	}
))

--[=[ 
@param self MaxBinaryHeap
@param i number
@param j number
@return MaxBinaryHeap
]=]
function MaxBinaryHeapFunctions.swap(self: MaxBinaryHeap, i: number, j: number): MaxBinaryHeap
	assert(i >= 1 and i <= self.size and j >= 1 and j <= self.size, "can't swap indexes that don't exist")
	local temp = self.arr[i]
	self.arr[i] = self.arr[j]
	self.arr[j] = temp
	return self
end

--[=[
@param self MaxBinaryHeap
@param i number
@return MaxBinaryHeap
]=]
function MaxBinaryHeapFunctions.sort(self: MaxBinaryHeap, i: number): MaxBinaryHeap
	assert(i >= 1 and i <= self.size, "can't sort from nonexistent index")
	local largest = i
	local left = 2 * i
	local right = 2 * i + 1

	if left <= self.size and self.arr[left] > self.arr[largest] then
		largest = left
	end

	if right <= self.size and self.arr[right] > self.arr[largest] then
		largest = right
	end

	if largest ~= i then
		self:swap(i, largest):sort(largest)
	end
	return self
end

--[=[
@param self MaxBinaryHeap
@param i number
@return MaxBinaryHeap
]=]
function MaxBinaryHeapFunctions.sortUp(self: MaxBinaryHeap, i: number): MaxBinaryHeap
	assert(i >= 1 and i <= self.size, "can't sort from nonexistent index")
	while i > 1 do
		local n = i // 2
		if self.arr[n] and self.arr[n] >= self.arr[i] then
			break
		end
		self:swap(i, n)
		i = n
	end
	return self
end

--[=[
@param self MaxBinaryHeap
@param i number
@param v number
@return MaxBinaryHeap
]=]
function MaxBinaryHeapFunctions.increaseKey(self: MaxBinaryHeap, i: number, v: number): MaxBinaryHeap
	assert(i >= 1 and i <= self.size and self.arr[i] <= v, "increaaseKey failed")
	self.arr[i] = v
	self:sortUp(i)
	return self
end

--[=[
@param self MaxBinaryHeap
@param i number
@param v number
@return MaxBinaryHeap
]=]
function MaxBinaryHeapFunctions.decreaseKey(self: MaxBinaryHeap, i: number, v: number): MaxBinaryHeap
	assert(i >= 1 and i <= self.size and self.arr[i] >= v, "decreaseKey failed")
	self.arr[i] = v
	self:sort(i)
	return self
end

--[=[
@param self MaxBinaryHeap
@param i number
@param v number
@return MaxBinaryHeap
]=]
function MaxBinaryHeapFunctions.changeKey(self: MaxBinaryHeap, i: number, v: number): MaxBinaryHeap
	assert(i >= 1 and i <= self.size, "changeKey failed")
	local v2 = self.arr[i]
	if v == v2 then
		return self
	end
	self.arr[i] = v
	if v > v2 then
		self:sortUp(i)
	else
		self:sort(i)
	end
	return self
end

--[=[
@param self MaxBinaryHeap
@param i number
@return MaxBinaryHeap
]=]
function MaxBinaryHeapFunctions.insert(self: MaxBinaryHeap, v: number): MaxBinaryHeap
	self.size += 1
	local index = self.size
	self.arr[index] = v
	self:sortUp(index)
	return self
end

--[=[
@param self MaxBinaryHeap
@param i number
@return MaxBinaryHeap
]=]
function MaxBinaryHeapFunctions.deleteKey(self: MaxBinaryHeap, i: number): MaxBinaryHeap
	assert(i >= 1 and i <= self.size, "can't delete nonexistent index")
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
@param self MaxBinaryHeap
@return number
]=]
function MaxBinaryHeapFunctions.getMax(self: MaxBinaryHeap): number
	assert(self.size > 0, "can't get max fo empty heap")
	return self.arr[1]
end

--[=[
@param self MaxBinaryHeap
@return number
]=]
function MaxBinaryHeapFunctions.extractMax(self: MaxBinaryHeap): number
	assert(self.size > 0, "can't get max of empty heap")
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
@param self MaxBinaryHeap
@return number
]=]
function MaxBinaryHeapFunctions.getMin(self: MaxBinaryHeap): number
	assert(self.size > 0, "can't get min of empty heap")
	local minFound = self.arr[self.size]

	for i = (self.size // 2) + 1, self.size - 1 do
		if self.arr[i] < minFound then
			minFound = self.arr[i]
		end
	end
	return minFound
end

--[=[
@param self MaxBinaryHeap
@return number
]=]
function MaxBinaryHeapFunctions.extractMin(self: MaxBinaryHeap): number
	assert(self.size > 0, "can't get min of empty heap")
	local minFound = self.arr[self.size]
	local minIndex = self.size

	for i = (self.size // 2) + 1, self.size - 1 do
		if self.arr[i] < minFound then
			minFound = self.arr[i]
			minIndex = i
		end
	end
	self:deleteKey(minIndex)
	return minFound
end

return {
	--[=[
	@return MaxBinaryHeap
	]=]
	new = function(): MaxBinaryHeap
		return setmetatable({
			size = 0,
			arr = {},
		}, { __index = MaxBinaryHeapFunctions })
	end,
}
