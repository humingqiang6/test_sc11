const std = @import("std");
const print = std.debug.print;

// Define a structure to store point information
const Point = struct {
    x: f32,
    y: f32,
    
    // Method to display the point
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
    
    // Method to calculate distance from origin
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Method to move the point by dx, dy
    pub fn move(self: *Point, dx: f32, dy: f32) void {
        self.x += dx;
        self.y += dy;
    }
};

// Function to save a point to a file
pub fn savePointToFile(point: Point, filename: []const u8) !void {
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    const output = try std.json.stringifyAlloc(std.heap.page_allocator, point, .{});
    defer std.heap.page_allocator.free(output);
    
    try file.writeAll(output);
}

pub fn main() !void {
    // Create a point
    var point = Point{ .x = 5.0, .y = 3.0 };
    
    print("Created point: ");
    point.display();
    print("Distance from origin: {d:.2}\n", .{point.distanceFromOrigin()});
    
    // Move the point
    point.move(2.0, 1.0);
    print("After moving by (2, 1): ");
    point.display();
    
    // Generate a random filename
    const random_filename = try std.fmt.allocPrint(std.heap.page_allocator, "point_data_{}.json", .{std.time.timestamp()});
    defer std.heap.page_allocator.free(random_filename);
    
    // Save the point to a file with random name
    try savePointToFile(point, random_filename);
    print("Point saved to file: {s}\n", .{random_filename});
}