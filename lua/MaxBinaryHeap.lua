--!strict
--!native
--!optimize 2

local MaxBinaryHeapFunctions = {}

--[=[ 
@param self MaxBinaryHeap
@param i number
@param j number
@return MaxBinaryHeap
]=]
function MaxBinaryHeapFunctions.swap(self, i, j)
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
function MaxBinaryHeapFunctions.sort(self, i)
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
function MaxBinaryHeapFunctions.sortUp(self, i)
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
function MaxBinaryHeapFunctions.increaseKey(self, i, v)
	if not (i >= 1 and i <= self.size and self.arr[i] >= v) then
		return self
	end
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
function MaxBinaryHeapFunctions.decreaseKey(self, i, v)
	if not (i >= 1 and i <= self.size and self.arr[i] <= v) then
		return self
	end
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
function MaxBinaryHeapFunctions.changeKey(self, i, v)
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
@param self MaxBinaryHeap
@param i number
@return MaxBinaryHeap
]=]
function MaxBinaryHeapFunctions.insert(self, v)
	self.size = self.size + 1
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
function MaxBinaryHeapFunctions.deleteKey(self, i)
	if not (i >= 1 and i <= self.size) then
		return self
	end
	self.size = self.size - 1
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
function MaxBinaryHeapFunctions.getMax(self)
	assert(self.size > 0, "can't get max of empty heap")
	return self.arr[1]
end

--[=[
@param self MaxBinaryHeap
@return number
]=]
function MaxBinaryHeapFunctions.extractMax(self)
	assert(self.size > 0, "can't get max of empty heap")
	local root = self.arr[1]
	self.size = self.size - 1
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
function MaxBinaryHeapFunctions.getMin(self)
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
function MaxBinaryHeapFunctions.extractMin(self)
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
	new = function()
		return setmetatable({
			size = 0,
			arr = {},
		}, { __index = MaxBinaryHeapFunctions })
	end,
}
