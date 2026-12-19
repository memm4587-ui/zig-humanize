const std = @import("std");

//"allocator" is needed to return the parsed string, "seconds" is taking values from user
pub fn getS(allocator: std.mem.Allocator, seconds: u64) ![]u8 {
    const leftover = seconds % 3600; //it is need for minutes and seconds

    const hours = seconds / 3600;
    const minutes = leftover / 60;
    const sec = leftover % 60;

    //parsing it in string adn return
    return try std.fmt.allocPrint(allocator, "{d}h {d}m {d}s", .{ hours, minutes, sec });
}

//test this shi
test "is getS working?" {
    const result = try getS(std.testing.allocator, 3680);
    defer std.testing.allocator.free(result);

    try std.testing.expectEqualStrings("1h 1m 20s", result);
}
