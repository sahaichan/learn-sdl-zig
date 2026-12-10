const Options = struct {
    SDLEvent: type,
};

pub fn get(options: Options) type {
    const SDLEvent = options.SDLEvent;

    return struct {

// End of prefix

extern fn cImGui_ImplSDL3_InitForOpenGL(*SDLWindow, *anyopaque, ) callconv(.c) bool;
extern fn cImGui_ImplSDL3_InitForVulkan(*SDLWindow, ) callconv(.c) bool;
extern fn cImGui_ImplSDL3_InitForD3D(*SDLWindow, ) callconv(.c) bool;
extern fn cImGui_ImplSDL3_InitForMetal(*SDLWindow, ) callconv(.c) bool;
extern fn cImGui_ImplSDL3_InitForSDLRenderer(*SDLWindow, *SDLRenderer, ) callconv(.c) bool;
extern fn cImGui_ImplSDL3_InitForSDLGPU(*SDLWindow, ) callconv(.c) bool;
extern fn cImGui_ImplSDL3_InitForOther(*SDLWindow, ) callconv(.c) bool;
extern fn cImGui_ImplSDL3_Shutdown() callconv(.c) void;
extern fn cImGui_ImplSDL3_NewFrame() callconv(.c) void;
extern fn cImGui_ImplSDL3_ProcessEvent(*const SDLEvent, ) callconv(.c) bool;
extern fn cImGui_ImplSDL3_SetGamepadMode(GamepadMode, ) callconv(.c) void;
extern fn cImGui_ImplSDL3_SetGamepadModeEx(GamepadMode, *?*SDLGamepad, c_int, ) callconv(.c) void;
pub const initForOpenGL = cImGui_ImplSDL3_InitForOpenGL;
pub const initForVulkan = cImGui_ImplSDL3_InitForVulkan;
pub const initForD3D = cImGui_ImplSDL3_InitForD3D;
pub const initForMetal = cImGui_ImplSDL3_InitForMetal;
pub const initForSDLRenderer = cImGui_ImplSDL3_InitForSDLRenderer;
pub const initForSDLGPU = cImGui_ImplSDL3_InitForSDLGPU;
pub const initForOther = cImGui_ImplSDL3_InitForOther;
pub const shutdown = cImGui_ImplSDL3_Shutdown;
pub const newFrame = cImGui_ImplSDL3_NewFrame;
pub const processEvent = cImGui_ImplSDL3_ProcessEvent;
pub const setGamepadMode = cImGui_ImplSDL3_SetGamepadMode;
pub const setGamepadModeEx = cImGui_ImplSDL3_SetGamepadModeEx;
pub const GamepadMode = enum(c_int) {
    auto_first = 0,
    auto_all = 1,
    manual = 2,
};
pub const SDLWindow = opaque {};
pub const SDLRenderer = opaque {};
pub const SDLGamepad = opaque {};
fn toUsize(v: anytype) usize {
    if (@typeInfo(@TypeOf(v)) == .@"enum") return @intFromEnum(v);
    return @intCast(v);
}
    };
}

// Start of postfix

