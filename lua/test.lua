--!strict
--!native
--!optimize 2

local dir = "./" .. (debug.getinfo(1).source:sub(2):match(".*/") or "")
package.path = package.path .. ";" .. dir .. "?.lua"

local TestFunctions = {}

function TestFunctions.addTest(self, testName)
	self.testsRan[#self.testsRan + 1] = testName or debug.getinfo(2, "n") or "unknown"
	return self
end

function TestFunctions.failTest(self)
	self.testsFailed[#self.testsFailed + 1] = #self.testsRan
	return self
end

local function tbleq(tbl1, tbl2)
	for i, v in pairs(tbl1) do
		if type(v) == "table" and type(tbl2[i]) == "table" then
			if not (v == tbl2[i] or tbleq(v, tbl2[i])) then
				return false
			end
		end
		if v ~= tbl2[i] then
			return false
		end
	end
	return true
end

function TestFunctions.expectExact(self, ...)
	self:addTest()
	if not tbleq(self.val, { ... }) then
		self:failTest()
	end
	return self
end

function TestFunctions.expectThrow(self)
	self.throwDismissed = true
	return self
end

local testCategories = {}

local TestCategoryFunctions = {}

function TestCategoryFunctions.testFunc(self, testName, func, ...)
	assert(type(func) == "function", "testFunc passed a non-function")
	local val = { pcall(func, ...) }
	local succeeded = val[1]
	table.remove(val, 1)
	local test = setmetatable({
		threw = not succeeded,
		val = val,
		testsFailed = {},
		testsRan = {},
		throwDismissed = false,
		testName = testName,
	}, { __index = TestFunctions })

	self.tests[#self.tests + 1] = test
	return test
end

function TestCategoryFunctions.test(self, testName, ...)
	local test = setmetatable({
		threw = false,
		val = { ... },
		testsFailed = {},
		testsRan = {},
		throwDismissed = false,
		testName = testName,
	}, { __index = TestFunctions })

	self.tests[#self.tests + 1] = test
	return test
end

function TestCategoryFunctions.dumpResults(self)
	local str = ""

	local amtPassed = 0
	local amtTotal = 0
	for i, v in ipairs(self.tests) do
		local throwFail = v.threw ~= v.throwDismissed
		local didTestPass = #v.testsFailed == 0 and not throwFail
		local testsFailed = not throwFail and #v.testsFailed or #v.testsFailed + 1
		local testsRan = #v.testsRan + 1
		local testsPassed = testsRan - testsFailed
		amtTotal = amtTotal + 1
		str = str
			.. "\n        "
			.. (didTestPass and "✅ " or "❌ ")
			.. i
			.. ". "
			.. v.testName
			.. " ("
			.. testsPassed
			.. "/"
			.. testsRan
			.. ")"

		if didTestPass then
			amtPassed = amtPassed + 1
		else
			str = str
				.. "\n            "
				.. (throwFail and "❌ " or "✅ ")
				.. "1. "
				.. (
					not throwFail and (v.threw and "Threw as expected (" .. v.val[1] .. ")" or "Test didn't throw")
					or (v.threw and "Threw unexpectingly (" .. v.val[1] .. ")" or "Didn't throw but was expected to")
				)

			local failIndex = 1
			for a, b in v.testsRan do
				local testFail = v.testsFailed[failIndex] and v.testsFailed[failIndex] == a
				if testFail then
					failIndex = failIndex + 1
				end
				str = str .. "\n            " .. (testFail and "❌ " or "✅ ") .. a + 1 .. ". " .. b
			end
		end
	end
	str = "\n    "
		.. (amtPassed == amtTotal and "✅ " or "❌ ")
		.. self.categoryName
		.. " ("
		.. amtPassed
		.. "/"
		.. amtTotal
		.. ")"
		.. (amtPassed == amtTotal and "" or str)

	print(str)
end

local TestCategory = {
	new = function(str)
		if not testCategories[str] then
			testCategories[str] = setmetatable({ tests = {}, categoryName = str }, { __index = TestCategoryFunctions })
		end
		return testCategories[str]
	end,
}

local MinBinaryHeapModule = require("MinBinaryHeap")
local MaxBinaryHeapModule = require("MaxBinaryHeap")

local AMOUNT_IN_HEAP = 100

local function addElementsToHeap(heap)
	local haventSeen = {}
	for i = 1, AMOUNT_IN_HEAP do
		haventSeen[#haventSeen + 1] = i
	end
	while #haventSeen > 0 do
		local n = math.random(1, #haventSeen)
		heap:insert(haventSeen[n])
		table.remove(haventSeen, n)
	end
end

local function checkBinary(heap, shouldBeGreaterAtTop)
	for i = 2, heap.size do
		if
			shouldBeGreaterAtTop and heap.arr[i] > heap.arr[i // 2]
			or not shouldBeGreaterAtTop and heap.arr[i] < heap.arr[i // 2]
		then
			return false
		end
	end
	return true
end

local MinBinaryHeap = MinBinaryHeapModule.new()
local MinBinaryTest = TestCategory.new("MinBinary")

MinBinaryTest:testFunc("Empty min", MinBinaryHeap.getMin, MinBinaryHeap):expectThrow()
MinBinaryTest:testFunc("Empty max", MinBinaryHeap.getMax, MinBinaryHeap):expectThrow()
MinBinaryTest:testFunc("Empty decrease", MinBinaryHeap.decreaseKey, MinBinaryHeap, 1, -1):expectThrow()
MinBinaryTest:testFunc("Empty increase", MinBinaryHeap.increaseKey, MinBinaryHeap, 1, 1):expectThrow()
MinBinaryTest:testFunc("Empty change", MinBinaryHeap.changeKey, MinBinaryHeap, 1, -1):expectThrow()
MinBinaryTest:testFunc("Empty delete", MinBinaryHeap.deleteKey, MinBinaryHeap, 1):expectThrow()
MinBinaryTest:testFunc("Empty sort", MinBinaryHeap.sort, MinBinaryHeap, 1):expectThrow()
MinBinaryTest:testFunc("Empty sortUp", MinBinaryHeap.sortUp, MinBinaryHeap, 1):expectThrow()
MinBinaryTest:testFunc("Empty swap", MinBinaryHeap.swap, MinBinaryHeap, 1, 2):expectThrow()
MinBinaryTest:testFunc("Add elements", addElementsToHeap, MinBinaryHeap)
MinBinaryTest:testFunc("getMin", MinBinaryHeap.getMin, MinBinaryHeap):expectExact(1)
MinBinaryTest:testFunc("getMax", MinBinaryHeap.getMax, MinBinaryHeap):expectExact(AMOUNT_IN_HEAP)
MinBinaryTest:testFunc("extractMin", MinBinaryHeap.extractMin, MinBinaryHeap):expectExact(1)
MinBinaryTest:testFunc("extractMax", MinBinaryHeap.extractMax, MinBinaryHeap):expectExact(AMOUNT_IN_HEAP)
MinBinaryTest:testFunc("getMin2", MinBinaryHeap.getMin, MinBinaryHeap):expectExact(2)
MinBinaryTest:testFunc("getMax2", MinBinaryHeap.getMax, MinBinaryHeap):expectExact(AMOUNT_IN_HEAP - 1)
MinBinaryTest:testFunc("Binary principles", checkBinary, MinBinaryHeap, false):expectExact(true)
MinBinaryTest:testFunc("increaseKey", MinBinaryHeap.increaseKey, MinBinaryHeap, 53, 538)
MinBinaryTest:testFunc("decreaseKey", MinBinaryHeap.decreaseKey, MinBinaryHeap, 84, -20)
MinBinaryTest:testFunc("changeKey", MinBinaryHeap.changeKey, MinBinaryHeap, 74, 3)
MinBinaryTest:testFunc("changeKey2", MinBinaryHeap.changeKey, MinBinaryHeap, 22, 80)
MinBinaryTest:testFunc("Binary principles 2", checkBinary, MinBinaryHeap, false):expectExact(true)

MinBinaryTest:dumpResults()

local MaxBinaryHeap = MaxBinaryHeapModule.new()
local MaxBinaryTest = TestCategory.new("MaxBinary")

MaxBinaryTest:testFunc("Empty min", MaxBinaryHeap.getMin, MaxBinaryHeap):expectThrow()
MaxBinaryTest:testFunc("Empty max", MaxBinaryHeap.getMax, MaxBinaryHeap):expectThrow()
MaxBinaryTest:testFunc("Empty decrease", MaxBinaryHeap.decreaseKey, MaxBinaryHeap, 1, -1):expectThrow()
MaxBinaryTest:testFunc("Empty increase", MaxBinaryHeap.increaseKey, MaxBinaryHeap, 1, 1):expectThrow()
MaxBinaryTest:testFunc("Empty change", MaxBinaryHeap.changeKey, MaxBinaryHeap, 1, -1):expectThrow()
MaxBinaryTest:testFunc("Empty delete", MaxBinaryHeap.deleteKey, MaxBinaryHeap, 1):expectThrow()
MaxBinaryTest:testFunc("Empty sort", MaxBinaryHeap.sort, MaxBinaryHeap, 1):expectThrow()
MaxBinaryTest:testFunc("Empty sortUp", MaxBinaryHeap.sortUp, MaxBinaryHeap, 1):expectThrow()
MaxBinaryTest:testFunc("Empty swap", MaxBinaryHeap.swap, MaxBinaryHeap, 1, 2):expectThrow()
MaxBinaryTest:testFunc("Add elements", addElementsToHeap, MaxBinaryHeap)
MaxBinaryTest:testFunc("getMin", MaxBinaryHeap.getMin, MaxBinaryHeap):expectExact(1)
MaxBinaryTest:testFunc("getMax", MaxBinaryHeap.getMax, MaxBinaryHeap):expectExact(AMOUNT_IN_HEAP)
MaxBinaryTest:testFunc("extractMin", MaxBinaryHeap.extractMin, MaxBinaryHeap):expectExact(1)
MaxBinaryTest:testFunc("extractMax", MaxBinaryHeap.extractMax, MaxBinaryHeap):expectExact(AMOUNT_IN_HEAP)
MaxBinaryTest:testFunc("getMin2", MaxBinaryHeap.getMin, MaxBinaryHeap):expectExact(2)
MaxBinaryTest:testFunc("getMax2", MaxBinaryHeap.getMax, MaxBinaryHeap):expectExact(AMOUNT_IN_HEAP - 1)
MaxBinaryTest:testFunc("Binary principles", checkBinary, MaxBinaryHeap, true):expectExact(true)
MaxBinaryTest:testFunc("increaseKey", MaxBinaryHeap.increaseKey, MaxBinaryHeap, 53, 538)
MaxBinaryTest:testFunc("decreaseKey", MaxBinaryHeap.decreaseKey, MaxBinaryHeap, 84, -20)
MaxBinaryTest:testFunc("changeKey", MaxBinaryHeap.changeKey, MaxBinaryHeap, 74, 3)
MaxBinaryTest:testFunc("changeKey2", MaxBinaryHeap.changeKey, MaxBinaryHeap, 22, 80)
MaxBinaryTest:testFunc("Binary principles 2", checkBinary, MaxBinaryHeap, true):expectExact(true)

MaxBinaryTest:dumpResults()

return {}
