--!strict
--!native
--!optimize 2

local MaxHeapFunctions = {}

export type MaxHeap = typeof(setmetatable(
	{} :: {
		size: number,
		arr: { number },
	},
	{} :: {
		__index: {
			swap: (self: MaxHeap, i: number, j: number) -> MaxHeap,
			sort: (self: MaxHeap, i: number) -> MaxHeap,
			sortUp: (self: MaxHeap, i: number) -> MaxHeap,
			increaseKey: (self: MaxHeap, i: number, v: number) -> MaxHeap,
			decreaseKey: (self: MaxHeap, i: number, v: number) -> MaxHeap,
			changeKey: (self: MaxHeap, i: number, v: number) -> MaxHeap,
			deleteKey: (self: MaxHeap, i: number) -> MaxHeap,
			insert: (self: MaxHeap, v: number) -> MaxHeap,
			getMin: (self: MaxHeap) -> number,
			extractMin: (self: MaxHeap) -> number,
			getMax: (self: MaxHeap) -> number,
			extractMax: (self: MaxHeap) -> number,
		},
	}
))

--[=[ 
@param self MaxHeap
@param i number
@param j number
@return MaxHeap
]=]
function MaxHeapFunctions.swap(self: MaxHeap, i: number, j: number): MaxHeap
	local temp = self.arr[i]
	self.arr[i] = self.arr[j]
	self.arr[j] = temp
	return self
end

--[=[
@param self MaxHeap
@param i number
@return MaxHeap
]=]
function MaxHeapFunctions.sort(self: MaxHeap, i: number): MaxHeap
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
@param self MaxHeap
@param i number
@return MaxHeap
]=]
function MaxHeapFunctions.sortUp(self: MaxHeap, i: number): MaxHeap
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
@param self MaxHeap
@param i number
@param v number
@return MaxHeap
]=]
function MaxHeapFunctions.increaseKey(self: MaxHeap, i: number, v: number): MaxHeap
	if not (i >= 1 and i <= self.size and self.arr[i] >= v) then
		return self
	end
	self.arr[i] = v
	self:sortUp(i)
	return self
end

--[=[
@param self MaxHeap
@param i number
@param v number
@return MaxHeap
]=]
function MaxHeapFunctions.decreaseKey(self: MaxHeap, i: number, v: number): MaxHeap
	if not (i >= 1 and i <= self.size and self.arr[i] <= v) then
		return self
	end
	self.arr[i] = v
	self:sort(i)
	return self
end

--[=[
@param self MaxHeap
@param i number
@param v number
@return MaxHeap
]=]
function MaxHeapFunctions.changeKey(self: MaxHeap, i: number, v: number): MaxHeap
	if not (i >= 1 and i <= self.size) then
		return self
	end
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
@param self MaxHeap
@param i number
@return MaxHeap
]=]
function MaxHeapFunctions.insert(self: MaxHeap, v: number): MaxHeap
	self.size += 1
	local index = self.size
	self.arr[index] = v
	self:sortUp(index)
	return self
end

--[=[
@param self MaxHeap
@param i number
@return MaxHeap
]=]
function MaxHeapFunctions.deleteKey(self: MaxHeap, i: number): MaxHeap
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
@param self MaxHeap
@return number
]=]
function MaxHeapFunctions.getMax(self: MaxHeap): number
	assert(self.size > 0, "can't get max fo empty heap")
	return self.arr[1]
end

--[=[
@param self MaxHeap
@return number
]=]
function MaxHeapFunctions.extractMax(self: MaxHeap): number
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
@param self MaxHeap
@return number
]=]
function MaxHeapFunctions.getMin(self: MaxHeap): number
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
@param self MaxHeap
@return number
]=]
function MaxHeapFunctions.extractMin(self: MaxHeap): number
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
	@return MaxHeap
	]=]
	new = function(): MaxHeap
		return setmetatable({
			size = 0,
			arr = {},
		}, { __index = MaxHeapFunctions })
	end,
}
