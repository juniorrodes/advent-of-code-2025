const std = @import("std");
const options = @import("config");

pub fn main() void {
    std.log.info("day {s}", .{options.day});
}
