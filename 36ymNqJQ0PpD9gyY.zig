// Zig error handling using union enums

// Define a custom error set
const MyError = error{
    InvalidInput,
    DivisionByZero,
    OutOfMemory,
};

// Define a union enum for result type that can hold either success value or error
const Result = union(enum) {
    ok: i32,        // Success case with value
    err: MyError,   // Error case
    
    // Helper function to check if result is OK
    fnisOk(self: Result) bool {
        return switch(self) {
            .ok => true,
            .err => false,
        };
    }
    
    // Helper function to get the value or handle error
    fnunwrap(self: Result) i32 {
        return switch(self) {
            .ok => |val| val,
            .err => |e| {
                std.debug.print("Error occurred: {}\n", .{e});
                return -1; // Return default error value
            },
        };
    }
};

const std = @import("std");

// Function that may return an error
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .err = MyError.DivisionByZero };
    }
    
    if (a < 0 or b < 0) {
        return Result{ .err = MyError.InvalidInput };
    }
    
    return Result{ .ok = a / b };
}

// Function that demonstrates error handling
fn processData(input: i32) void {
    std.debug.print("Processing input: {}\n", .{input});
    
    var result = divide(100, input);
    
    if (result.isOk()) {
        std.debug.print("Division result: {}\n", .{result.unwrap()});
    } else {
        std.debug.print("Failed to divide numbers\n");
    }
}

pub fn main() void {
    std.debug.print("Zig Error Handling with Union Enums\n", .{});
    std.debug.print("==============================\n", .{});
    
    // Test cases
    processData(10);  // Should succeed
    processData(0);   // Should fail with DivisionByZero
    processData(-5);  // Should fail with InvalidInput
    
    // Direct usage of the union enum
    std.debug.print("\nDirect usage:\n", .{});
    var success_result = Result{ .ok = 42 };
    var error_result = Result{ .err = MyError.OutOfMemory };
    
    std.debug.print("Success result: {}\n", .{success_result.unwrap()});
    std.debug.print("Error result: {}\n", .{error_result.unwrap()});
}