local string1 = "Hello World"
print(string1)

for i in string1:gmatch(".") do     -- . is a magic character which represents every character
    print(i)
end

for num = 1, 5 do
    print(num)              -- prints 1, 2, 3, 4, 5
end

local cur = false

while cur == false do
local userInput = io.read()
if string.lower(userInput) == "yes" then        -- converts to lower case, have to use string beforehand
cur = true
end
end

local tableValues = {"john", "mary", "joseph", "jesus"}         -- just an array

for _, name in ipairs(tableValues) do       -- gets key and pair values using ipairs
print(name)
end

local assocArray = {name = "john", age = 34}        -- associative array
for index, val in pairs(assocArray) do      -- pairs is used to get both key and pair values from assoc array
print(index .. val)
end

local function getNames(getLastName)        -- returns the last item in an array (so long as it is a string)
    local lenArray = #getLastName       -- # is used like len() in Python, no -1 in Lua
    local valToReturn = getLastName[lenArray]
    if type(valToReturn) ~= "string" then
        return nil      -- nil is Lua's null
    end
    return valToReturn
end


local nameValues = {"sherlock", "saul", 5}

local lastName = getNames(nameValues)

print(lastName)     -- returns nil