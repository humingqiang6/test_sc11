const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 10.5, .y = 20.3 };
    
    // Generate a random filename
    var seed: u64 = @bitCast(std.time.milliTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    const rand = prng.random();
    
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var filename_buffer: [20]u8 = undefined;
    const filename = try std.fmt.bufPrint(&filename_buffer, "point_{}.dat", .{rand.int(u32)});
    
    // Write the point to the file
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    try file.writeStruct(point);
    
    std.debug.print("Point {{x: {}, y: {}}} saved to file: {s}\n", .{ point.x, point.y, filename });
}
