const std = @import("std");
const App = @import("model/app.zig").App;

const sdl = @cImport({
    @cInclude("SDL3/SDL.h");
});

pub fn main() !void {
    const screen_width: i32 = 640;
    const screen_height: i32 = 480;

    var app = try App.init(screen_width, screen_height);
    defer app.deinit();

    try app.loadMedia("./assets/hello-sdl3.bmp");

    var quit: bool = false;
    var event: sdl.SDL_Event = undefined;

    while (!quit) {
        while (sdl.SDL_PollEvent(&event)) {
            if (event.type == sdl.SDL_EVENT_QUIT) {
                quit = true;
            }
        }

        try app.render();
    }
}
