const DrawData = @import("dear_imgui").DrawData;
const TextureData = @import("dear_imgui").TextureData;
const Viewport = @import("dear_imgui").Viewport;

// End of prefix

pub const DrawIdx = c_ushort;
extern fn cImGui_ImplSDLRenderer3_Init(*SDLRenderer, ) callconv(.c) bool;
extern fn cImGui_ImplSDLRenderer3_Shutdown() callconv(.c) void;
extern fn cImGui_ImplSDLRenderer3_NewFrame() callconv(.c) void;
extern fn cImGui_ImplSDLRenderer3_RenderDrawData(*DrawData, *SDLRenderer, ) callconv(.c) void;
extern fn cImGui_ImplSDLRenderer3_CreateDeviceObjects() callconv(.c) void;
extern fn cImGui_ImplSDLRenderer3_DestroyDeviceObjects() callconv(.c) void;
extern fn cImGui_ImplSDLRenderer3_UpdateTexture(*TextureData, ) callconv(.c) void;
pub const init = cImGui_ImplSDLRenderer3_Init;
pub const shutdown = cImGui_ImplSDLRenderer3_Shutdown;
pub const newFrame = cImGui_ImplSDLRenderer3_NewFrame;
pub const renderDrawData = cImGui_ImplSDLRenderer3_RenderDrawData;
pub const createDeviceObjects = cImGui_ImplSDLRenderer3_CreateDeviceObjects;
pub const destroyDeviceObjects = cImGui_ImplSDLRenderer3_DestroyDeviceObjects;
pub const updateTexture = cImGui_ImplSDLRenderer3_UpdateTexture;
pub const SDLRenderer = opaque {};
pub const ImplSDLRenderer3RenderState = extern struct {
    renderer: ?*SDLRenderer,
};
fn toUsize(v: anytype) usize {
    if (@typeInfo(@TypeOf(v)) == .@"enum") return @intFromEnum(v);
    return @intCast(v);
}

// Start of postfix

