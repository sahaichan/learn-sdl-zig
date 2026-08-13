const std = @import("std");
const sdl = @cImport({
    @cInclude("SDL3/SDL.h");
    @cInclude("SDL3_image/SDL_image.h");
});

pub const LTexture = struct {
    m_texture: ?*sdl.SDL_Texture = null,
    m_width: i32 = 0,
    m_height: i32 = 0,

    /// Initializes a default LTexture
    pub fn init() LTexture {
        return LTexture{};
    }

    /// Cleans up texture memory (Replaces C++ Destructor / destroy)
    pub fn deinit(self: *LTexture) void {
        self.destroy();
    }

    /// Cleans up texture
    pub fn destroy(self: *LTexture) void {
        if (self.m_texture) |tex| {
            sdl.SDL_DestroyTexture(tex);
            self.m_texture = null;
            self.m_width = 0;
            self.m_height = 0;
        }
    }

    /// Loads texture from disk
    pub fn loadFromFile(self: *LTexture, renderer: ?*sdl.SDL_Renderer, path: [:0]const u8) bool {
        // Free pre-existing texture if any
        self.destroy();

        // Load surface from file
        const loaded_surface = sdl.IMG_Load(path.ptr) orelse {
            sdl.SDL_Log("Unable to load image %s! SDL_image Error: %s\n", path.ptr, sdl.SDL_GetError());
            return false;
        };
        defer sdl.SDL_DestroySurface(loaded_surface);

        // Create texture from surface
        const new_texture = sdl.SDL_CreateTextureFromSurface(renderer, loaded_surface) orelse {
            sdl.SDL_Log("Unable to create texture from %s! SDL Error: %s\n", path.ptr, sdl.SDL_GetError());
            return false;
        };

        // Extract dimensions directly from the loaded surface
        self.m_width = loaded_surface.*.w;
        self.m_height = loaded_surface.*.h;
        self.m_texture = new_texture;

        return true;
    }

    /// Draws texture at position (x, y)
    pub fn render(self: *const LTexture, renderer: ?*sdl.SDL_Renderer, x: f32, y: f32) void {
        const tex = self.m_texture orelse return;

        const render_quad = sdl.SDL_FRect{
            .x = x,
            .y = y,
            .w = @floatFromInt(self.m_width),
            .h = @floatFromInt(self.m_height),
        };

        _ = sdl.SDL_RenderTexture(renderer, tex, null, &render_quad);
    }

    /// Gets texture dimensions and load state
    pub fn getWidth(self: *const LTexture) i32 {
        return self.m_width;
    }

    pub fn getHeight(self: *const LTexture) i32 {
        return self.m_height;
    }

    pub fn isLoaded(self: *const LTexture) bool {
        return self.m_texture != null;
    }
};
