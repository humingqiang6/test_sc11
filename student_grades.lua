-- Lua表存储学生成绩并计算平均分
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

-- 打印结果
print("学生列表:")
for i, student in ipairs(student_grades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("\n平均分: " .. string.format("%.2f", average))

-- 返回数据表和平均分
return {
    students = student_grades,
    average = average
}