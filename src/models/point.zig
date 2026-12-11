const sdl3 = @import("sdl3");
const Vec3 = @import("vec3.zig").Vec3;

pub const Point = struct {
    position: Vec3,
    size: f32,

    pub fn toRect(self: Point) sdl3.rect.FRect {
        const half_size = self.size / 2;

        return .{
            .x = self.position.x - half_size,
            .y = self.position.y - half_size,
            .h = self.size,
            .w = self.size,
        };
    }

    pub fn toScreenSpace(self: Point, width: f32, height: f32) Point {
        return .{
            .position = .{
                .x = (self.position.x + 1) / 2 * width,
                .y = (1 - self.position.y) / 2 * height,
                .z = self.position.z,
            },
            .size = self.size,
        };
    }

    pub fn toNDC(self: Point) Point {
        return .{
            .position = .{
                .x = self.position.x / -self.position.z,
                .y = self.position.y / -self.position.z,
                .z = self.position.z,
            },
            .size = self.size,
        };
    }
};
