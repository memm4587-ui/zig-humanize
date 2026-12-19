const std = @import("std");

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    const michael: i8 = 2;
    const me: i8 = 4;
    
    try stdout.print("Sigma's age is {d}\n", .{me});
    try stdout.print("Hello, Zig! Michael is {d}\n", .{michael});
    try stdout.print("Hello, Zig!\n", .{});
}
