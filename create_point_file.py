import struct
import random
import string

# Define a simple point structure
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

# Create a point instance
point = Point(10.5, 20.3)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"{random_name}.dat"

# Write the point data to the file in binary format (similar to how Zig would do it)
with open(filename, 'wb') as f:
    # Pack the x and y coordinates as 32-bit floats
    data = struct.pack('ff', point.x, point.y)
    f.write(data)

print(f"Point {{x: {point.x}, y: {point.y}}} saved to file: {filename}")

# Also create the Zig file that would do the same thing if Zig was available
zig_code = '''const std = @import("std");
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
    
    std.debug.print("Point {{x: {}, y: {}}} saved to file: {s}\\n", .{ point.x, point.y, filename });
}
'''

with open('/workspace/point_struct.zig', 'w') as f:
    f.write(zig_code)

print("Zig code saved to point_struct.zig")