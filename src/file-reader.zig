const std = @import("std");
const config = @import("config");

pub fn read_file(allocator: std.mem.Allocator) ![]u8 {
    const file_path = try std.fmt.allocPrint(allocator, "res/day_{s}.txt", .{config.day});
    const file = try std.fs.cwd().openFile(file_path, .{ .mode = .read_only });
    defer file.close();

    const stat = try file.stat();
    const file_size = stat.size;

    const buffer = try allocator.alloc(u8, file_size);
    var reader = file.readerStreaming(buffer);
    reader.interface.fill(buffer.len) catch |e| {
        if (e == std.Io.Reader.Error.EndOfStream) {
            return buffer;
        }
        return e;
    };

    return buffer;
}
