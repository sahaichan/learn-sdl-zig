const sdl = @cImport({
    @cInclude("SDL3/SDL.h");
});

pub const App = struct {
    window: *sdl.SDL_Window,
    screen_surface: *sdl.SDL_Surface,
    hello_world: ?*sdl.SDL_Surface = null,

    pub fn init(width: i32, height: i32) !App {
        if (!sdl.SDL_Init(sdl.SDL_INIT_VIDEO)) return error.SdlInitFailed;
        errdefer sdl.SDL_Quit();

        const window = sdl.SDL_CreateWindow("SDL3 Tutorial", width, height, 0) orelse return error.WindowCreationFailed;
        errdefer sdl.SDL_DestroyWindow(window);

        const surface = sdl.SDL_GetWindowSurface(window) orelse return error.SurfaceCreationFailed;

        return App{
            .window = window,
            .screen_surface = surface,
        };
    }

    pub fn deinit(self: *App) void {
        if (self.hello_world) |surf| {
            sdl.SDL_DestroySurface(surf);
            self.hello_world = null;
        }
        sdl.SDL_DestroyWindow(self.window);
        sdl.SDL_Quit();
    }

    pub fn loadMedia(self: *App, path: [:0]const u8) !void {
        self.hello_world = sdl.SDL_LoadBMP(path.ptr);

        if (self.hello_world == null) {
            sdl.SDL_Log("Unable to load image %s! SDL Error: %s\n", path.ptr, sdl.SDL_GetError());
            return error.ImageLoadFailed;
        }
    }

    pub fn render(self: *App) !void {
        const image = self.hello_world orelse return error.NoMediaLoad;

        const white = sdl.SDL_MapSurfaceRGB(self.screen_surface, 0xFF, 0xFF, 0x00);
        if (!sdl.SDL_FillSurfaceRect(self.screen_surface, null, white)) {
            sdl.SDL_Log("Unable to fill surface rect! SDL Error: %s\n", sdl.SDL_GetError());
            return error.FillRectFailed;
        }

        if (!sdl.SDL_BlitSurface(image, null, self.screen_surface, null)) {
            sdl.SDL_Log("Unable to blit surface! SDL Error: %s\n", sdl.SDL_GetError());
            return error.BlitFailed;
        }

        if (!sdl.SDL_UpdateWindowSurface(self.window)) {
            sdl.SDL_Log("Unable to update window surface! SDL Error: %s\n", sdl.SDL_GetError());
            return error.UpdateWindowFailed;
        }
    }
};
