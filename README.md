# what is it?
this is a simple zig library, that parse seconds to human-readable values   
# how to use it?
firstly, write next command in terminal
```bash
zig fetch --save git+https://github.com/memm4587-ui/zig-humanize
```
next, add it in your build.zig
```zig
const fozig = b.dependency("fozig", .{
    .target = target,
    .optimize = optimize,
});
exe.root_module.addImport("fozig", fozig.module("fozig"));
```
### small example of using this library
```zig
const std = @import("std");
const fozig = @import("fozig");

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();

    const formatted = try fozig.getS(gpa.allocator(), 3680);
    defer gpa.allocator().free(formatted);

    std.debug.print("{s}\n", .{formatted}); 
}
```
