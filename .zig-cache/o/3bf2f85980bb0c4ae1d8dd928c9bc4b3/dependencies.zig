pub const packages = struct {
    pub const @"sdl-0.5.3+3.4.14-SDL--v4eqAGuIKFsspMVxBxZf1OIEmmH-yHDdEl9ZRdX" = struct {
        pub const build_root = "/home/sahai/learn/sdl_learn/zig-pkg/sdl-0.5.3+3.4.14-SDL--v4eqAGuIKFsspMVxBxZf1OIEmmH-yHDdEl9ZRdX";
        pub const build_zig = @import("sdl-0.5.3+3.4.14-SDL--v4eqAGuIKFsspMVxBxZf1OIEmmH-yHDdEl9ZRdX");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
            .{ "sdl_linux_deps", "sdl_linux_deps-0.0.0-SDL_lgR3hgAGRy-98ShWuT1PO5sRJRq1KX_kKeOOPnRj" },
        };
    };
    pub const @"sdl_linux_deps-0.0.0-SDL_lgR3hgAGRy-98ShWuT1PO5sRJRq1KX_kKeOOPnRj" = struct {
        pub const available = true;
        pub const build_root = "/home/sahai/learn/sdl_learn/zig-pkg/sdl_linux_deps-0.0.0-SDL_lgR3hgAGRy-98ShWuT1PO5sRJRq1KX_kKeOOPnRj";
        pub const build_zig = @import("sdl_linux_deps-0.0.0-SDL_lgR3hgAGRy-98ShWuT1PO5sRJRq1KX_kKeOOPnRj");
        pub const deps: []const struct { []const u8, []const u8 } = &.{
        };
    };
};

pub const root_deps: []const struct { []const u8, []const u8 } = &.{
    .{ "sdl", "sdl-0.5.3+3.4.14-SDL--v4eqAGuIKFsspMVxBxZf1OIEmmH-yHDdEl9ZRdX" },
};
