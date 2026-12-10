const DrawData = @import("dear_imgui").DrawData;
const TextureData = @import("dear_imgui").TextureData;
const Viewport = @import("dear_imgui").Viewport;

const nullptr = null;
const SDLGPUTextureFormat = c_uint;
const SDLGPUSampleCount = c_uint;
const SDLGPUSwapchainComposition = c_uint;
const SDLGPUPresentMode = c_uint;

const Options = struct {
    SDLGPUCommandBuffer: type,
    SDLGPURenderPass: type,
    SDLGPUGraphicsPipeline: type,
    SDLGPUDevice: type,
    SDLGPUSampler: type,
    SDL_GPU_TEXTUREFORMAT_INVALID: c_int,
    SDL_GPU_SAMPLECOUNT_1: c_int,
    SDL_GPU_SWAPCHAINCOMPOSITION_SDR: c_int,
    SDL_GPU_PRESENTMODE_VSYNC: c_int,
};

pub fn get(options: Options) type {
    const SDLGPUCommandBuffer = options.SDLGPUCommandBuffer;
    const SDLGPURenderPass = options.SDLGPURenderPass;
    const SDLGPUGraphicsPipeline = options.SDLGPUGraphicsPipeline;
    const SDLGPUDevice = options.SDLGPUDevice;
    const SDLGPUSampler = options.SDLGPUSampler;
    const SDL_GPU_TEXTUREFORMAT_INVALID = options.SDL_GPU_TEXTUREFORMAT_INVALID;
    const SDL_GPU_SAMPLECOUNT_1 = options.SDL_GPU_SAMPLECOUNT_1;
    const SDL_GPU_SWAPCHAINCOMPOSITION_SDR = options.SDL_GPU_SWAPCHAINCOMPOSITION_SDR;
    const SDL_GPU_PRESENTMODE_VSYNC = options.SDL_GPU_PRESENTMODE_VSYNC;

    return struct {

// End of prefix

pub const DrawIdx = c_ushort;
extern fn cImGui_ImplSDLGPU3_Init(*ImplSDLGPU3InitInfo, ) callconv(.c) bool;
extern fn cImGui_ImplSDLGPU3_Shutdown() callconv(.c) void;
extern fn cImGui_ImplSDLGPU3_NewFrame() callconv(.c) void;
extern fn cImGui_ImplSDLGPU3_PrepareDrawData(*DrawData, *SDLGPUCommandBuffer, ) callconv(.c) void;
extern fn cImGui_ImplSDLGPU3_RenderDrawData(*DrawData, *SDLGPUCommandBuffer, *SDLGPURenderPass, ) callconv(.c) void;
extern fn cImGui_ImplSDLGPU3_RenderDrawDataEx(*DrawData, *SDLGPUCommandBuffer, *SDLGPURenderPass, *SDLGPUGraphicsPipeline, ) callconv(.c) void;
extern fn cImGui_ImplSDLGPU3_CreateDeviceObjects() callconv(.c) void;
extern fn cImGui_ImplSDLGPU3_DestroyDeviceObjects() callconv(.c) void;
extern fn cImGui_ImplSDLGPU3_UpdateTexture(*TextureData, ) callconv(.c) void;
pub const init = cImGui_ImplSDLGPU3_Init;
pub const shutdown = cImGui_ImplSDLGPU3_Shutdown;
pub const newFrame = cImGui_ImplSDLGPU3_NewFrame;
pub const prepareDrawData = cImGui_ImplSDLGPU3_PrepareDrawData;
pub const renderDrawData = cImGui_ImplSDLGPU3_RenderDrawData;
pub const renderDrawDataEx = cImGui_ImplSDLGPU3_RenderDrawDataEx;
pub const createDeviceObjects = cImGui_ImplSDLGPU3_CreateDeviceObjects;
pub const destroyDeviceObjects = cImGui_ImplSDLGPU3_DestroyDeviceObjects;
pub const updateTexture = cImGui_ImplSDLGPU3_UpdateTexture;
pub const ImplSDLGPU3InitInfo = extern struct {
    device: [*c]SDLGPUDevice = nullptr,
    color_target_format: SDLGPUTextureFormat = SDL_GPU_TEXTUREFORMAT_INVALID,
    msaa_samples: SDLGPUSampleCount = SDL_GPU_SAMPLECOUNT_1,
    swapchain_composition: SDLGPUSwapchainComposition = SDL_GPU_SWAPCHAINCOMPOSITION_SDR,
    present_mode: SDLGPUPresentMode = SDL_GPU_PRESENTMODE_VSYNC,
};
pub const ImplSDLGPU3RenderState = extern struct {
    device: [*c]SDLGPUDevice,
    sampler_linear: [*c]SDLGPUSampler,
    sampler_nearest: [*c]SDLGPUSampler,
    sampler_current: [*c]SDLGPUSampler,
};
fn toUsize(v: anytype) usize {
    if (@typeInfo(@TypeOf(v)) == .@"enum") return @intFromEnum(v);
    return @intCast(v);
}
    };
}

// Start of postfix

