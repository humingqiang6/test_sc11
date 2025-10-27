// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для создания новой точки
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

const std = @import("std");
const print = std.debug.print;

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point.init(3.5, 7.2);
    
    // Выводим информацию о точке
    point.print();
    
    // Сохраняем в файл со случайным именем
    const random_name = "point_data_" ++ std.fmt.comptimePrint("{}", .{std.time.timestamp()}) ++ ".txt";
    const file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    try file.writeAll(std.fmt.allocPrint(try file.allocator, "Point coordinates: x={d}, y={d}\n", .{ point.x, point.y }));
    
    print("Point data saved to {s}\n", .{random_name});
}