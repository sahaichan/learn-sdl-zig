const std = @import("std");
const sdl3 = @import("sdl3");
const Point = @import("models/point.zig").Point;
const Vec3 = @import("models/vec3.zig").Vec3;

const window_width = 1280 / 2;
const window_height = 720 / 2;

pub fn main() !void {
    const init_flags = sdl3.InitFlags{ .video = true };
    try sdl3.init(init_flags);
    defer sdl3.shutdown();
    defer sdl3.quit(init_flags);

    const window, const renderer = try sdl3.render.Renderer.initWithWindow("Point of view", window_width, window_height, .{});
    defer window.deinit();
    defer renderer.deinit();

    try renderer.setVSync(.{ .on_each_num_refresh = 1 });

    var points = [_]Vec3{
        .init(1, 1, -8),
        .init(1, 1, -9),
        .init(1, 1, -10),
        .init(1, 1, -11),
        .init(1, 1, -12),
        .init(1, 1, -13),
        .init(1, -1, -8),
        .init(1, -1, -9),
        .init(1, -1, -10),
        .init(1, -1, -11),
        .init(1, -1, -12),
        .init(1, -1, -13),
        .init(-1, 1, -8),
        .init(-1, 1, -9),
        .init(-1, 1, -10),
        .init(-1, 1, -11),
        .init(-1, 1, -12),
        .init(-1, 1, -13),
        .init(-1, -1, -8),
        .init(-1, -1, -9),
        .init(-1, -1, -10),
        .init(-1, -1, -11),
        .init(-1, -1, -12),
        .init(-1, -1, -13),
    };

    var distance: f32 = 8;
    const movement_speed: f32 = 4;

    var running = true;
    var previous_frame_ns = sdl3.timer.getNanosecondsSinceInit();

    while (running) {
        const current_frame_ns = sdl3.timer.getNanosecondsSinceInit();
        const delta_ns = current_frame_ns - previous_frame_ns;
        previous_frame_ns = current_frame_ns;
        const delta_s = @as(f32, @floatFromInt(delta_ns)) / std.time.ns_per_s;

        const keys = sdl3.keyboard.getState();
        const previous_distance = distance;

        if (keys[@backingInt(sdl3.Scancode.w)]) {
            distance -= movement_speed * delta_s;
        } else if (keys[@backingInt(sdl3.Scancode.s)]) {
            distance += movement_speed * delta_s;
        }

        distance = @min(8, @max(1, distance));

        const change = previous_distance - distance;

        for (&points) |*point| {
            point.z += change;
        }

        try renderer.setDrawColor(.{ .r = 227, .g = 115, .b = 94, .a = 255 });
        try renderer.clear();

        try renderer.setDrawColor(.{ .r = 0, .g = 0, .b = 0, .a = 255 });
        for (&points) |position| {
            const point = Point{ .position = position, .size = 20 };
            try renderer.renderFillRect(point.toNDC().toScreenSpace(window_width, window_height).toRect());
        }

        try renderer.present();

        while (sdl3.events.poll()) |event| {
            switch (event) {
                .quit => running = false,
                .key_down => |keyboad| {
                    if (keyboad.key == .escape) {
                        running = false;
                    }
                },
                else => {},
            }
        }
    }
}
