local filename = arg[1]

local text = ""
for line in io.lines(filename) do
    text = line
end

local orderlist = "rvbgyo"
local frequencymap = {}

for i = 1, #orderlist do
    local char = orderlist:sub(i,i)
    frequencymap[char] = 0
end

local textlength = string.len(text)

for i = 1, textlength do
    local currentchar = text:sub(i, i)
    frequencymap[currentchar] = frequencymap[currentchar] + 1 
end

newstring = "" 

for i = 1, #orderlist do
    local char = orderlist:sub(i,i)
    newstring = newstring .. string.rep(char, frequencymap[char])
end

local distancemap = {
    r = {
        r = 6,
        o = 1,
        y = 2,
        g = 3,
        b = 4,
        v = 5
    },
    o = {
        r = 5,
        o = 6,
        y = 1,
        g = 2,
        b = 3,
        v = 4
    },
    y = {
        r = 4,
        o = 5,
        y = 6,
        g = 1,
        b = 2,
        v = 3
    },
    g = {
        r = 3,
        o = 4,
        y = 5,
        g = 6,
        b = 1,
        v = 2
    },
    b = {
        r = 2,
        o = 3,
        y = 4,
        g = 5,
        b = 6,
        v = 1
    },
    v = {
        r = 1,
        o = 2,
        y = 3,
        g = 4,
        b = 5,
        v = 6
    } 
}

local textlength = string.len(newstring)
local current = "r"
local distance = 0

for i = 1, textlength do
    newwaypoint = string.sub(newstring, i, i)
    distance = distance + distancemap[current][newwaypoint]
    current = newwaypoint
end

print(distance)
