-- 生成随机命名的Lua文件来存储学生成绩
math.randomseed(os.time()) -- 设置随机种子

-- 生成随机文件名
local random_name = ""
local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
for i = 1, 10 do
    random_name = random_name .. chars:sub(math.random(1, #chars), math.random(1, #chars))
end

local filename = "/workspace/" .. random_name .. ".lua"

-- 学生成绩数据
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- 计算平均分
local total = 0
local count = 0
for i, student in ipairs(student_grades) do
    total = total + student.grade
    count = count + 1
end

local average = total / count

-- 将数据写入随机命名的文件
local file = io.open(filename, "w")
if file then
    file:write("-- 学生成绩数据 - 随机生成的文件\n")
    file:write("local student_data = {\n")
    file:write("    students = {\n")
    
    for i, student in ipairs(student_grades) do
        file:write(string.format('        {name = "%s", grade = %d},\n', student.name, student.grade))
    end
    
    file:write("    },\n")
    file:write(string.format("    average = %.2f\n", average))
    file:write("}\n\n")
    file:write("return student_data\n")
    
    file:close()
    print("学生成绩数据已保存到文件: " .. filename)
    print("平均分: " .. string.format("%.2f", average))
else
    print("无法创建文件: " .. filename)
end