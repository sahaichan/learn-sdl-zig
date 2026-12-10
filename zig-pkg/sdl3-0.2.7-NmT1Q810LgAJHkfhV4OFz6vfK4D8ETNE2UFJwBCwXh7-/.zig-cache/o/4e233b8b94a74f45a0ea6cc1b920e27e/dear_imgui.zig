//! We provide these as part of the main library since code linking the backends needs it anyway. We
//! don't provide these in the static libraries as the logger needs to be in the main Zig
//! compilation unit to find `std_options`.

const std = @import("std");
const assert = std.debug.assert;
const log = std.log.scoped(.imgui);

pub export fn __imgui_zig_assert(cond: bool) callconv(.c) void {
    std.debug.assert(cond);
}

pub export fn __imgui_zig_log(msgz: [*:0]const u8) callconv(.c) void {
    if (zig.silence_logs > 0) return;
    const msg = std.mem.trim(u8, std.mem.span(msgz), "\n\r");
    if (std.mem.find(u8, msg, "[imgui-error]") != null) {
        log.err("{s}", .{msg});
    } else {
        log.info("{s}", .{msg});
    }
}

/// Zig specific helpers not part of the offical Dear ImGUI API.
pub const zig = struct {
    /// How many `beginSilenceLogs` scopes deep are we.
    pub var silence_logs: usize = 0;

    /// Turns off Dear ImGUI logs until `endSilenceLogs`. May be useful to avoid Dear ImGUI from
    /// logging from the implementation of a logger UI. Locks are not sufficient in this case since
    /// a recursive lock would fail to protect against this case, and a non-recursive lock would
    /// result in a deadlock. May be called recurseively.
    pub fn beginSilenceLogs() void {
        silence_logs += 1;
    }

    /// See `beginSilenceLogs`.
    pub fn endSilenceLogs() void {
        silence_logs -= 1;
    }
};


// End of prefix

const IMGUI_VERSION = "1.92.5";
const IMGUI_VERSION_NUM = 19250;
const ImTextureID_Invalid: TextureID = 0;
const IMGUI_PAYLOAD_TYPE_COLOR_3F = "_COL3F";
const IMGUI_PAYLOAD_TYPE_COLOR_4F = "_COL4F";
const IM_UNICODE_CODEPOINT_INVALID = 0xFFFD;
const IM_UNICODE_CODEPOINT_MAX = 0x10FFFF;
const IM_COL32_R_SHIFT = 0;
const IM_COL32_G_SHIFT = 8;
const IM_COL32_B_SHIFT = 16;
const IM_COL32_A_SHIFT = 24;
const IM_COL32_A_MASK = 0xFF000000;
const IM_DRAWLIST_TEX_LINES_WIDTH_MAX = 32;
const ImFontAtlasRectId_Invalid = -1;
pub const DrawIdx = c_ushort;
pub const ID = c_uint;
pub const S8 = u8;
pub const U8 = u8;
pub const S16 = c_short;
pub const U16 = c_ushort;
pub const S32 = c_int;
pub const U32 = c_uint;
pub const S64 = c_longlong;
pub const U64 = c_ulonglong;
pub const DrawTextFlags = c_int;
pub const KeyChord = c_int;
pub const Wchar32 = c_uint;
pub const Wchar16 = c_ushort;
pub const Wchar = Wchar32;
pub const SelectionUserData = S64;
pub const InputTextCallback = *const fn([*c]InputTextCallbackData, ) callconv(.c) c_int;
pub const SizeCallback = *const fn([*c]SizeCallbackData, ) callconv(.c) void;
pub const MemAllocFunc = *const fn(usize, ?*anyopaque, ) callconv(.c) ?*anyopaque;
pub const MemFreeFunc = *const fn(?*anyopaque, ?*anyopaque, ) callconv(.c) void;
pub const TextureID = U64;
pub const DrawCallback = *const fn([*c]const DrawList, [*c]const DrawCmd, ) callconv(.c) void;
pub const FontAtlasRectId = c_int;
extern fn ImTextureRef_GetTexID(*const TextureRef, ) callconv(.c) TextureID;
extern fn ImGui_CreateContext(?*FontAtlas, ) callconv(.c) ?*Context;
extern fn ImGui_DestroyContext(?*Context, ) callconv(.c) void;
extern fn ImGui_GetCurrentContext() callconv(.c) ?*Context;
extern fn ImGui_SetCurrentContext(*Context, ) callconv(.c) void;
extern fn ImGui_GetIO() callconv(.c) ?*IO;
extern fn ImGui_GetPlatformIO() callconv(.c) ?*PlatformIO;
extern fn ImGui_GetStyle() callconv(.c) ?*Style;
extern fn ImGui_NewFrame() callconv(.c) void;
extern fn ImGui_EndFrame() callconv(.c) void;
extern fn ImGui_Render() callconv(.c) void;
extern fn ImGui_GetDrawData() callconv(.c) ?*DrawData;
extern fn ImGui_ShowDemoWindow(?*bool, ) callconv(.c) void;
extern fn ImGui_ShowMetricsWindow(?*bool, ) callconv(.c) void;
extern fn ImGui_ShowDebugLogWindow(?*bool, ) callconv(.c) void;
extern fn ImGui_ShowIDStackToolWindow() callconv(.c) void;
extern fn ImGui_ShowIDStackToolWindowEx(?*bool, ) callconv(.c) void;
extern fn ImGui_ShowAboutWindow(?*bool, ) callconv(.c) void;
extern fn ImGui_ShowStyleEditor(?*Style, ) callconv(.c) void;
extern fn ImGui_ShowStyleSelector([*c]const u8, ) callconv(.c) bool;
extern fn ImGui_ShowFontSelector([*c]const u8, ) callconv(.c) void;
extern fn ImGui_ShowUserGuide() callconv(.c) void;
extern fn ImGui_GetVersion() callconv(.c) [*c]const u8;
extern fn ImGui_StyleColorsDark(?*Style, ) callconv(.c) void;
extern fn ImGui_StyleColorsLight(?*Style, ) callconv(.c) void;
extern fn ImGui_StyleColorsClassic(?*Style, ) callconv(.c) void;
extern fn ImGui_Begin([*c]const u8, ?*bool, WindowFlags, ) callconv(.c) bool;
extern fn ImGui_End() callconv(.c) void;
extern fn ImGui_BeginChild([*c]const u8, Vec2, ChildFlags, WindowFlags, ) callconv(.c) bool;
extern fn ImGui_BeginChildID(ID, Vec2, ChildFlags, WindowFlags, ) callconv(.c) bool;
extern fn ImGui_EndChild() callconv(.c) void;
extern fn ImGui_IsWindowAppearing() callconv(.c) bool;
extern fn ImGui_IsWindowCollapsed() callconv(.c) bool;
extern fn ImGui_IsWindowFocused(FocusedFlags, ) callconv(.c) bool;
extern fn ImGui_IsWindowHovered(HoveredFlags, ) callconv(.c) bool;
extern fn ImGui_GetWindowDrawList() callconv(.c) ?*DrawList;
extern fn ImGui_GetWindowDpiScale() callconv(.c) f32;
extern fn ImGui_GetWindowPos() callconv(.c) Vec2;
extern fn ImGui_GetWindowSize() callconv(.c) Vec2;
extern fn ImGui_GetWindowWidth() callconv(.c) f32;
extern fn ImGui_GetWindowHeight() callconv(.c) f32;
extern fn ImGui_GetWindowViewport() callconv(.c) ?*Viewport;
extern fn ImGui_SetNextWindowPos(Vec2, Cond, ) callconv(.c) void;
extern fn ImGui_SetNextWindowPosEx(Vec2, Cond, Vec2, ) callconv(.c) void;
extern fn ImGui_SetNextWindowSize(Vec2, Cond, ) callconv(.c) void;
extern fn ImGui_SetNextWindowSizeConstraints(Vec2, Vec2, SizeCallback, ?*anyopaque, ) callconv(.c) void;
extern fn ImGui_SetNextWindowContentSize(Vec2, ) callconv(.c) void;
extern fn ImGui_SetNextWindowCollapsed(bool, Cond, ) callconv(.c) void;
extern fn ImGui_SetNextWindowFocus() callconv(.c) void;
extern fn ImGui_SetNextWindowScroll(Vec2, ) callconv(.c) void;
extern fn ImGui_SetNextWindowBgAlpha(f32, ) callconv(.c) void;
extern fn ImGui_SetNextWindowViewport(ID, ) callconv(.c) void;
extern fn ImGui_SetWindowPos(Vec2, Cond, ) callconv(.c) void;
extern fn ImGui_SetWindowSize(Vec2, Cond, ) callconv(.c) void;
extern fn ImGui_SetWindowCollapsed(bool, Cond, ) callconv(.c) void;
extern fn ImGui_SetWindowFocus() callconv(.c) void;
extern fn ImGui_SetWindowPosStr([*c]const u8, Vec2, Cond, ) callconv(.c) void;
extern fn ImGui_SetWindowSizeStr([*c]const u8, Vec2, Cond, ) callconv(.c) void;
extern fn ImGui_SetWindowCollapsedStr([*c]const u8, bool, Cond, ) callconv(.c) void;
extern fn ImGui_SetWindowFocusStr([*c]const u8, ) callconv(.c) void;
extern fn ImGui_GetScrollX() callconv(.c) f32;
extern fn ImGui_GetScrollY() callconv(.c) f32;
extern fn ImGui_SetScrollX(f32, ) callconv(.c) void;
extern fn ImGui_SetScrollY(f32, ) callconv(.c) void;
extern fn ImGui_GetScrollMaxX() callconv(.c) f32;
extern fn ImGui_GetScrollMaxY() callconv(.c) f32;
extern fn ImGui_SetScrollHereX(f32, ) callconv(.c) void;
extern fn ImGui_SetScrollHereY(f32, ) callconv(.c) void;
extern fn ImGui_SetScrollFromPosX(f32, f32, ) callconv(.c) void;
extern fn ImGui_SetScrollFromPosY(f32, f32, ) callconv(.c) void;
extern fn ImGui_PushFontFloat(*Font, f32, ) callconv(.c) void;
extern fn ImGui_PopFont() callconv(.c) void;
extern fn ImGui_GetFont() callconv(.c) ?*Font;
extern fn ImGui_GetFontSize() callconv(.c) f32;
extern fn ImGui_GetFontBaked() callconv(.c) ?*FontBaked;
extern fn ImGui_PushStyleColor(Col, U32, ) callconv(.c) void;
extern fn ImGui_PushStyleColorImVec4(Col, Vec4, ) callconv(.c) void;
extern fn ImGui_PopStyleColor() callconv(.c) void;
extern fn ImGui_PopStyleColorEx(c_int, ) callconv(.c) void;
extern fn ImGui_PushStyleVar(StyleVar, f32, ) callconv(.c) void;
extern fn ImGui_PushStyleVarImVec2(StyleVar, Vec2, ) callconv(.c) void;
extern fn ImGui_PushStyleVarX(StyleVar, f32, ) callconv(.c) void;
extern fn ImGui_PushStyleVarY(StyleVar, f32, ) callconv(.c) void;
extern fn ImGui_PopStyleVar() callconv(.c) void;
extern fn ImGui_PopStyleVarEx(c_int, ) callconv(.c) void;
extern fn ImGui_PushItemFlag(ItemFlags, bool, ) callconv(.c) void;
extern fn ImGui_PopItemFlag() callconv(.c) void;
extern fn ImGui_PushItemWidth(f32, ) callconv(.c) void;
extern fn ImGui_PopItemWidth() callconv(.c) void;
extern fn ImGui_SetNextItemWidth(f32, ) callconv(.c) void;
extern fn ImGui_CalcItemWidth() callconv(.c) f32;
extern fn ImGui_PushTextWrapPos(f32, ) callconv(.c) void;
extern fn ImGui_PopTextWrapPos() callconv(.c) void;
extern fn ImGui_GetFontTexUvWhitePixel() callconv(.c) Vec2;
extern fn ImGui_GetColorU32(Col, ) callconv(.c) U32;
extern fn ImGui_GetColorU32Ex(Col, f32, ) callconv(.c) U32;
extern fn ImGui_GetColorU32ImVec4(Vec4, ) callconv(.c) U32;
extern fn ImGui_GetColorU32ImU32(U32, ) callconv(.c) U32;
extern fn ImGui_GetColorU32ImU32Ex(U32, f32, ) callconv(.c) U32;
extern fn ImGui_GetStyleColorVec4(Col, ) callconv(.c) ?*const Vec4;
extern fn ImGui_GetCursorScreenPos() callconv(.c) Vec2;
extern fn ImGui_SetCursorScreenPos(Vec2, ) callconv(.c) void;
extern fn ImGui_GetContentRegionAvail() callconv(.c) Vec2;
extern fn ImGui_GetCursorPos() callconv(.c) Vec2;
extern fn ImGui_GetCursorPosX() callconv(.c) f32;
extern fn ImGui_GetCursorPosY() callconv(.c) f32;
extern fn ImGui_SetCursorPos(Vec2, ) callconv(.c) void;
extern fn ImGui_SetCursorPosX(f32, ) callconv(.c) void;
extern fn ImGui_SetCursorPosY(f32, ) callconv(.c) void;
extern fn ImGui_GetCursorStartPos() callconv(.c) Vec2;
extern fn ImGui_Separator() callconv(.c) void;
extern fn ImGui_SameLine() callconv(.c) void;
extern fn ImGui_SameLineEx(f32, f32, ) callconv(.c) void;
extern fn ImGui_NewLine() callconv(.c) void;
extern fn ImGui_Spacing() callconv(.c) void;
extern fn ImGui_Dummy(Vec2, ) callconv(.c) void;
extern fn ImGui_Indent() callconv(.c) void;
extern fn ImGui_IndentEx(f32, ) callconv(.c) void;
extern fn ImGui_Unindent() callconv(.c) void;
extern fn ImGui_UnindentEx(f32, ) callconv(.c) void;
extern fn ImGui_BeginGroup() callconv(.c) void;
extern fn ImGui_EndGroup() callconv(.c) void;
extern fn ImGui_AlignTextToFramePadding() callconv(.c) void;
extern fn ImGui_GetTextLineHeight() callconv(.c) f32;
extern fn ImGui_GetTextLineHeightWithSpacing() callconv(.c) f32;
extern fn ImGui_GetFrameHeight() callconv(.c) f32;
extern fn ImGui_GetFrameHeightWithSpacing() callconv(.c) f32;
extern fn ImGui_PushID([*c]const u8, ) callconv(.c) void;
extern fn ImGui_PushIDStr([*c]const u8, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_PushIDPtr(*const anyopaque, ) callconv(.c) void;
extern fn ImGui_PushIDInt(c_int, ) callconv(.c) void;
extern fn ImGui_PopID() callconv(.c) void;
extern fn ImGui_GetID([*c]const u8, ) callconv(.c) ID;
extern fn ImGui_GetIDStr([*c]const u8, [*c]const u8, ) callconv(.c) ID;
extern fn ImGui_GetIDPtr(*const anyopaque, ) callconv(.c) ID;
extern fn ImGui_GetIDInt(c_int, ) callconv(.c) ID;
extern fn ImGui_TextUnformatted([*c]const u8, ) callconv(.c) void;
extern fn ImGui_TextUnformattedEx([*c]const u8, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_Text([*c]const u8, ..., ) callconv(.c) void;
extern fn ImGui_TextColored(Vec4, [*c]const u8, ..., ) callconv(.c) void;
extern fn ImGui_TextDisabled([*c]const u8, ..., ) callconv(.c) void;
extern fn ImGui_TextWrapped([*c]const u8, ..., ) callconv(.c) void;
extern fn ImGui_LabelText([*c]const u8, [*c]const u8, ..., ) callconv(.c) void;
extern fn ImGui_BulletText([*c]const u8, ..., ) callconv(.c) void;
extern fn ImGui_SeparatorText([*c]const u8, ) callconv(.c) void;
extern fn ImGui_Button([*c]const u8, ) callconv(.c) bool;
extern fn ImGui_ButtonEx([*c]const u8, Vec2, ) callconv(.c) bool;
extern fn ImGui_SmallButton([*c]const u8, ) callconv(.c) bool;
extern fn ImGui_InvisibleButton([*c]const u8, Vec2, ButtonFlags, ) callconv(.c) bool;
extern fn ImGui_ArrowButton([*c]const u8, Dir, ) callconv(.c) bool;
extern fn ImGui_Checkbox([*c]const u8, *bool, ) callconv(.c) bool;
extern fn ImGui_CheckboxFlagsIntPtr([*c]const u8, *c_int, c_int, ) callconv(.c) bool;
extern fn ImGui_CheckboxFlagsUintPtr([*c]const u8, *c_uint, c_uint, ) callconv(.c) bool;
extern fn ImGui_RadioButton([*c]const u8, bool, ) callconv(.c) bool;
extern fn ImGui_RadioButtonIntPtr([*c]const u8, *c_int, c_int, ) callconv(.c) bool;
extern fn ImGui_ProgressBar(f32, Vec2, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_Bullet() callconv(.c) void;
extern fn ImGui_TextLink([*c]const u8, ) callconv(.c) bool;
extern fn ImGui_TextLinkOpenURL([*c]const u8, ) callconv(.c) bool;
extern fn ImGui_TextLinkOpenURLEx([*c]const u8, [*c]const u8, ) callconv(.c) bool;
extern fn ImGui_Image(TextureRef, Vec2, ) callconv(.c) void;
extern fn ImGui_ImageEx(TextureRef, Vec2, Vec2, Vec2, ) callconv(.c) void;
extern fn ImGui_ImageWithBg(TextureRef, Vec2, ) callconv(.c) void;
extern fn ImGui_ImageWithBgEx(TextureRef, Vec2, Vec2, Vec2, Vec4, Vec4, ) callconv(.c) void;
extern fn ImGui_ImageButton([*c]const u8, TextureRef, Vec2, ) callconv(.c) bool;
extern fn ImGui_ImageButtonEx([*c]const u8, TextureRef, Vec2, Vec2, Vec2, Vec4, Vec4, ) callconv(.c) bool;
extern fn ImGui_BeginCombo([*c]const u8, [*c]const u8, ComboFlags, ) callconv(.c) bool;
extern fn ImGui_EndCombo() callconv(.c) void;
extern fn ImGui_ComboChar([*c]const u8, *c_int, [*][*c]const u8, c_int, ) callconv(.c) bool;
extern fn ImGui_ComboCharEx([*c]const u8, *c_int, [*][*c]const u8, c_int, c_int, ) callconv(.c) bool;
extern fn ImGui_Combo([*c]const u8, *c_int, [*c]const u8, ) callconv(.c) bool;
extern fn ImGui_ComboEx([*c]const u8, *c_int, [*c]const u8, c_int, ) callconv(.c) bool;
extern fn ImGui_ComboCallback([*c]const u8, *c_int, *const fn(?*anyopaque, c_int, ) callconv(.c) [*c]const u8, *anyopaque, c_int, ) callconv(.c) bool;
extern fn ImGui_ComboCallbackEx([*c]const u8, *c_int, *const fn(?*anyopaque, c_int, ) callconv(.c) [*c]const u8, *anyopaque, c_int, c_int, ) callconv(.c) bool;
extern fn ImGui_DragFloat([*c]const u8, *f32, ) callconv(.c) bool;
extern fn ImGui_DragFloatEx([*c]const u8, *f32, f32, f32, f32, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_DragFloat2([*c]const u8, *[2]f32, ) callconv(.c) bool;
extern fn ImGui_DragFloat2Ex([*c]const u8, *[2]f32, f32, f32, f32, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_DragFloat3([*c]const u8, *[3]f32, ) callconv(.c) bool;
extern fn ImGui_DragFloat3Ex([*c]const u8, *[3]f32, f32, f32, f32, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_DragFloat4([*c]const u8, *[4]f32, ) callconv(.c) bool;
extern fn ImGui_DragFloat4Ex([*c]const u8, *[4]f32, f32, f32, f32, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_DragFloatRange2([*c]const u8, *f32, *f32, ) callconv(.c) bool;
extern fn ImGui_DragFloatRange2Ex([*c]const u8, *f32, *f32, f32, f32, f32, [*c]const u8, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_DragInt([*c]const u8, *c_int, ) callconv(.c) bool;
extern fn ImGui_DragIntEx([*c]const u8, *c_int, f32, c_int, c_int, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_DragInt2([*c]const u8, *[2]c_int, ) callconv(.c) bool;
extern fn ImGui_DragInt2Ex([*c]const u8, *[2]c_int, f32, c_int, c_int, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_DragInt3([*c]const u8, *[3]c_int, ) callconv(.c) bool;
extern fn ImGui_DragInt3Ex([*c]const u8, *[3]c_int, f32, c_int, c_int, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_DragInt4([*c]const u8, *[4]c_int, ) callconv(.c) bool;
extern fn ImGui_DragInt4Ex([*c]const u8, *[4]c_int, f32, c_int, c_int, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_DragIntRange2([*c]const u8, *c_int, *c_int, ) callconv(.c) bool;
extern fn ImGui_DragIntRange2Ex([*c]const u8, *c_int, *c_int, f32, c_int, c_int, [*c]const u8, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_DragScalar([*c]const u8, DataType, *anyopaque, ) callconv(.c) bool;
extern fn ImGui_DragScalarEx([*c]const u8, DataType, *anyopaque, f32, ?*const anyopaque, ?*const anyopaque, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_DragScalarN([*c]const u8, DataType, *anyopaque, c_int, ) callconv(.c) bool;
extern fn ImGui_DragScalarNEx([*c]const u8, DataType, *anyopaque, c_int, f32, ?*const anyopaque, ?*const anyopaque, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_SliderFloat([*c]const u8, *f32, f32, f32, ) callconv(.c) bool;
extern fn ImGui_SliderFloatEx([*c]const u8, *f32, f32, f32, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_SliderFloat2([*c]const u8, *[2]f32, f32, f32, ) callconv(.c) bool;
extern fn ImGui_SliderFloat2Ex([*c]const u8, *[2]f32, f32, f32, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_SliderFloat3([*c]const u8, *[3]f32, f32, f32, ) callconv(.c) bool;
extern fn ImGui_SliderFloat3Ex([*c]const u8, *[3]f32, f32, f32, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_SliderFloat4([*c]const u8, *[4]f32, f32, f32, ) callconv(.c) bool;
extern fn ImGui_SliderFloat4Ex([*c]const u8, *[4]f32, f32, f32, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_SliderAngle([*c]const u8, *f32, ) callconv(.c) bool;
extern fn ImGui_SliderAngleEx([*c]const u8, *f32, f32, f32, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_SliderInt([*c]const u8, *c_int, c_int, c_int, ) callconv(.c) bool;
extern fn ImGui_SliderIntEx([*c]const u8, *c_int, c_int, c_int, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_SliderInt2([*c]const u8, *[2]c_int, c_int, c_int, ) callconv(.c) bool;
extern fn ImGui_SliderInt2Ex([*c]const u8, *[2]c_int, c_int, c_int, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_SliderInt3([*c]const u8, *[3]c_int, c_int, c_int, ) callconv(.c) bool;
extern fn ImGui_SliderInt3Ex([*c]const u8, *[3]c_int, c_int, c_int, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_SliderInt4([*c]const u8, *[4]c_int, c_int, c_int, ) callconv(.c) bool;
extern fn ImGui_SliderInt4Ex([*c]const u8, *[4]c_int, c_int, c_int, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_SliderScalar([*c]const u8, DataType, *anyopaque, *const anyopaque, *const anyopaque, ) callconv(.c) bool;
extern fn ImGui_SliderScalarEx([*c]const u8, DataType, *anyopaque, *const anyopaque, *const anyopaque, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_SliderScalarN([*c]const u8, DataType, *anyopaque, c_int, *const anyopaque, *const anyopaque, ) callconv(.c) bool;
extern fn ImGui_SliderScalarNEx([*c]const u8, DataType, *anyopaque, c_int, *const anyopaque, *const anyopaque, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_VSliderFloat([*c]const u8, Vec2, *f32, f32, f32, ) callconv(.c) bool;
extern fn ImGui_VSliderFloatEx([*c]const u8, Vec2, *f32, f32, f32, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_VSliderInt([*c]const u8, Vec2, *c_int, c_int, c_int, ) callconv(.c) bool;
extern fn ImGui_VSliderIntEx([*c]const u8, Vec2, *c_int, c_int, c_int, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_VSliderScalar([*c]const u8, Vec2, DataType, *anyopaque, *const anyopaque, *const anyopaque, ) callconv(.c) bool;
extern fn ImGui_VSliderScalarEx([*c]const u8, Vec2, DataType, *anyopaque, *const anyopaque, *const anyopaque, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_InputText([*c]const u8, *u8, usize, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputTextEx([*c]const u8, *u8, usize, InputTextFlags, InputTextCallback, ?*anyopaque, ) callconv(.c) bool;
extern fn ImGui_InputTextMultiline([*c]const u8, *u8, usize, ) callconv(.c) bool;
extern fn ImGui_InputTextMultilineEx([*c]const u8, *u8, usize, Vec2, InputTextFlags, InputTextCallback, ?*anyopaque, ) callconv(.c) bool;
extern fn ImGui_InputTextWithHint([*c]const u8, [*c]const u8, *u8, usize, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputTextWithHintEx([*c]const u8, [*c]const u8, *u8, usize, InputTextFlags, InputTextCallback, ?*anyopaque, ) callconv(.c) bool;
extern fn ImGui_InputFloat([*c]const u8, *f32, ) callconv(.c) bool;
extern fn ImGui_InputFloatEx([*c]const u8, *f32, f32, f32, [*c]const u8, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputFloat2([*c]const u8, *[2]f32, ) callconv(.c) bool;
extern fn ImGui_InputFloat2Ex([*c]const u8, *[2]f32, [*c]const u8, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputFloat3([*c]const u8, *[3]f32, ) callconv(.c) bool;
extern fn ImGui_InputFloat3Ex([*c]const u8, *[3]f32, [*c]const u8, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputFloat4([*c]const u8, *[4]f32, ) callconv(.c) bool;
extern fn ImGui_InputFloat4Ex([*c]const u8, *[4]f32, [*c]const u8, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputInt([*c]const u8, *c_int, ) callconv(.c) bool;
extern fn ImGui_InputIntEx([*c]const u8, *c_int, c_int, c_int, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputInt2([*c]const u8, *[2]c_int, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputInt3([*c]const u8, *[3]c_int, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputInt4([*c]const u8, *[4]c_int, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputDouble([*c]const u8, *f64, ) callconv(.c) bool;
extern fn ImGui_InputDoubleEx([*c]const u8, *f64, f64, f64, [*c]const u8, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputScalar([*c]const u8, DataType, *anyopaque, ) callconv(.c) bool;
extern fn ImGui_InputScalarEx([*c]const u8, DataType, *anyopaque, ?*const anyopaque, ?*const anyopaque, [*c]const u8, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputScalarN([*c]const u8, DataType, *anyopaque, c_int, ) callconv(.c) bool;
extern fn ImGui_InputScalarNEx([*c]const u8, DataType, *anyopaque, c_int, ?*const anyopaque, ?*const anyopaque, [*c]const u8, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_ColorEdit3([*c]const u8, *[3]f32, ColorEditFlags, ) callconv(.c) bool;
extern fn ImGui_ColorEdit4([*c]const u8, *[4]f32, ColorEditFlags, ) callconv(.c) bool;
extern fn ImGui_ColorPicker3([*c]const u8, *[3]f32, ColorEditFlags, ) callconv(.c) bool;
extern fn ImGui_ColorPicker4([*c]const u8, *[4]f32, ColorEditFlags, ?*const f32, ) callconv(.c) bool;
extern fn ImGui_ColorButton([*c]const u8, Vec4, ColorEditFlags, ) callconv(.c) bool;
extern fn ImGui_ColorButtonEx([*c]const u8, Vec4, ColorEditFlags, Vec2, ) callconv(.c) bool;
extern fn ImGui_SetColorEditOptions(ColorEditFlags, ) callconv(.c) void;
extern fn ImGui_TreeNode([*c]const u8, ) callconv(.c) bool;
extern fn ImGui_TreeNodeStr([*c]const u8, [*c]const u8, ..., ) callconv(.c) bool;
extern fn ImGui_TreeNodePtr(*const anyopaque, [*c]const u8, ..., ) callconv(.c) bool;
extern fn ImGui_TreeNodeEx([*c]const u8, TreeNodeFlags, ) callconv(.c) bool;
extern fn ImGui_TreeNodeExStr([*c]const u8, TreeNodeFlags, [*c]const u8, ..., ) callconv(.c) bool;
extern fn ImGui_TreeNodeExPtr(*const anyopaque, TreeNodeFlags, [*c]const u8, ..., ) callconv(.c) bool;
extern fn ImGui_TreePush([*c]const u8, ) callconv(.c) void;
extern fn ImGui_TreePushPtr(*const anyopaque, ) callconv(.c) void;
extern fn ImGui_TreePop() callconv(.c) void;
extern fn ImGui_GetTreeNodeToLabelSpacing() callconv(.c) f32;
extern fn ImGui_CollapsingHeader([*c]const u8, TreeNodeFlags, ) callconv(.c) bool;
extern fn ImGui_CollapsingHeaderBoolPtr([*c]const u8, *bool, TreeNodeFlags, ) callconv(.c) bool;
extern fn ImGui_SetNextItemOpen(bool, Cond, ) callconv(.c) void;
extern fn ImGui_SetNextItemStorageID(ID, ) callconv(.c) void;
extern fn ImGui_Selectable([*c]const u8, ) callconv(.c) bool;
extern fn ImGui_SelectableEx([*c]const u8, bool, SelectableFlags, Vec2, ) callconv(.c) bool;
extern fn ImGui_SelectableBoolPtr([*c]const u8, *bool, SelectableFlags, ) callconv(.c) bool;
extern fn ImGui_SelectableBoolPtrEx([*c]const u8, *bool, SelectableFlags, Vec2, ) callconv(.c) bool;
extern fn ImGui_BeginMultiSelect(MultiSelectFlags, ) callconv(.c) ?*MultiSelectIO;
extern fn ImGui_BeginMultiSelectEx(MultiSelectFlags, c_int, c_int, ) callconv(.c) ?*MultiSelectIO;
extern fn ImGui_EndMultiSelect() callconv(.c) ?*MultiSelectIO;
extern fn ImGui_SetNextItemSelectionUserData(SelectionUserData, ) callconv(.c) void;
extern fn ImGui_IsItemToggledSelection() callconv(.c) bool;
extern fn ImGui_BeginListBox([*c]const u8, Vec2, ) callconv(.c) bool;
extern fn ImGui_EndListBox() callconv(.c) void;
extern fn ImGui_ListBox([*c]const u8, *c_int, [*][*c]const u8, c_int, c_int, ) callconv(.c) bool;
extern fn ImGui_ListBoxCallback([*c]const u8, *c_int, *const fn(?*anyopaque, c_int, ) callconv(.c) [*c]const u8, *anyopaque, c_int, ) callconv(.c) bool;
extern fn ImGui_ListBoxCallbackEx([*c]const u8, *c_int, *const fn(?*anyopaque, c_int, ) callconv(.c) [*c]const u8, *anyopaque, c_int, c_int, ) callconv(.c) bool;
extern fn ImGui_PlotLines([*c]const u8, *const f32, c_int, ) callconv(.c) void;
extern fn ImGui_PlotLinesEx([*c]const u8, *const f32, c_int, c_int, [*c]const u8, f32, f32, Vec2, c_int, ) callconv(.c) void;
extern fn ImGui_PlotLinesCallback([*c]const u8, *const fn(?*anyopaque, c_int, ) callconv(.c) f32, *anyopaque, c_int, ) callconv(.c) void;
extern fn ImGui_PlotLinesCallbackEx([*c]const u8, *const fn(?*anyopaque, c_int, ) callconv(.c) f32, *anyopaque, c_int, c_int, [*c]const u8, f32, f32, Vec2, ) callconv(.c) void;
extern fn ImGui_PlotHistogram([*c]const u8, *const f32, c_int, ) callconv(.c) void;
extern fn ImGui_PlotHistogramEx([*c]const u8, *const f32, c_int, c_int, [*c]const u8, f32, f32, Vec2, c_int, ) callconv(.c) void;
extern fn ImGui_PlotHistogramCallback([*c]const u8, *const fn(?*anyopaque, c_int, ) callconv(.c) f32, *anyopaque, c_int, ) callconv(.c) void;
extern fn ImGui_PlotHistogramCallbackEx([*c]const u8, *const fn(?*anyopaque, c_int, ) callconv(.c) f32, *anyopaque, c_int, c_int, [*c]const u8, f32, f32, Vec2, ) callconv(.c) void;
extern fn ImGui_BeginMenuBar() callconv(.c) bool;
extern fn ImGui_EndMenuBar() callconv(.c) void;
extern fn ImGui_BeginMainMenuBar() callconv(.c) bool;
extern fn ImGui_EndMainMenuBar() callconv(.c) void;
extern fn ImGui_BeginMenu([*c]const u8, ) callconv(.c) bool;
extern fn ImGui_BeginMenuEx([*c]const u8, bool, ) callconv(.c) bool;
extern fn ImGui_EndMenu() callconv(.c) void;
extern fn ImGui_MenuItem([*c]const u8, ) callconv(.c) bool;
extern fn ImGui_MenuItemEx([*c]const u8, [*c]const u8, bool, bool, ) callconv(.c) bool;
extern fn ImGui_MenuItemBoolPtr([*c]const u8, [*c]const u8, *bool, bool, ) callconv(.c) bool;
extern fn ImGui_BeginTooltip() callconv(.c) bool;
extern fn ImGui_EndTooltip() callconv(.c) void;
extern fn ImGui_SetTooltip([*c]const u8, ..., ) callconv(.c) void;
extern fn ImGui_BeginItemTooltip() callconv(.c) bool;
extern fn ImGui_SetItemTooltip([*c]const u8, ..., ) callconv(.c) void;
extern fn ImGui_BeginPopup([*c]const u8, WindowFlags, ) callconv(.c) bool;
extern fn ImGui_BeginPopupModal([*c]const u8, ?*bool, WindowFlags, ) callconv(.c) bool;
extern fn ImGui_EndPopup() callconv(.c) void;
extern fn ImGui_OpenPopup([*c]const u8, PopupFlags, ) callconv(.c) void;
extern fn ImGui_OpenPopupID(ID, PopupFlags, ) callconv(.c) void;
extern fn ImGui_OpenPopupOnItemClick([*c]const u8, PopupFlags, ) callconv(.c) void;
extern fn ImGui_CloseCurrentPopup() callconv(.c) void;
extern fn ImGui_BeginPopupContextItem() callconv(.c) bool;
extern fn ImGui_BeginPopupContextItemEx([*c]const u8, PopupFlags, ) callconv(.c) bool;
extern fn ImGui_BeginPopupContextWindow() callconv(.c) bool;
extern fn ImGui_BeginPopupContextWindowEx([*c]const u8, PopupFlags, ) callconv(.c) bool;
extern fn ImGui_BeginPopupContextVoid() callconv(.c) bool;
extern fn ImGui_BeginPopupContextVoidEx([*c]const u8, PopupFlags, ) callconv(.c) bool;
extern fn ImGui_IsPopupOpen([*c]const u8, PopupFlags, ) callconv(.c) bool;
extern fn ImGui_BeginTable([*c]const u8, c_int, TableFlags, ) callconv(.c) bool;
extern fn ImGui_BeginTableEx([*c]const u8, c_int, TableFlags, Vec2, f32, ) callconv(.c) bool;
extern fn ImGui_EndTable() callconv(.c) void;
extern fn ImGui_TableNextRow() callconv(.c) void;
extern fn ImGui_TableNextRowEx(TableRowFlags, f32, ) callconv(.c) void;
extern fn ImGui_TableNextColumn() callconv(.c) bool;
extern fn ImGui_TableSetColumnIndex(c_int, ) callconv(.c) bool;
extern fn ImGui_TableSetupColumn([*c]const u8, TableColumnFlags, ) callconv(.c) void;
extern fn ImGui_TableSetupColumnEx([*c]const u8, TableColumnFlags, f32, ID, ) callconv(.c) void;
extern fn ImGui_TableSetupScrollFreeze(c_int, c_int, ) callconv(.c) void;
extern fn ImGui_TableHeader([*c]const u8, ) callconv(.c) void;
extern fn ImGui_TableHeadersRow() callconv(.c) void;
extern fn ImGui_TableAngledHeadersRow() callconv(.c) void;
extern fn ImGui_TableGetSortSpecs() callconv(.c) ?*TableSortSpecs;
extern fn ImGui_TableGetColumnCount() callconv(.c) c_int;
extern fn ImGui_TableGetColumnIndex() callconv(.c) c_int;
extern fn ImGui_TableGetRowIndex() callconv(.c) c_int;
extern fn ImGui_TableGetColumnName(c_int, ) callconv(.c) [*c]const u8;
extern fn ImGui_TableGetColumnFlags(c_int, ) callconv(.c) TableColumnFlags;
extern fn ImGui_TableSetColumnEnabled(c_int, bool, ) callconv(.c) void;
extern fn ImGui_TableGetHoveredColumn() callconv(.c) c_int;
extern fn ImGui_TableSetBgColor(TableBgTarget, U32, c_int, ) callconv(.c) void;
extern fn ImGui_Columns() callconv(.c) void;
extern fn ImGui_ColumnsEx(c_int, [*c]const u8, bool, ) callconv(.c) void;
extern fn ImGui_NextColumn() callconv(.c) void;
extern fn ImGui_GetColumnIndex() callconv(.c) c_int;
extern fn ImGui_GetColumnWidth(c_int, ) callconv(.c) f32;
extern fn ImGui_SetColumnWidth(c_int, f32, ) callconv(.c) void;
extern fn ImGui_GetColumnOffset(c_int, ) callconv(.c) f32;
extern fn ImGui_SetColumnOffset(c_int, f32, ) callconv(.c) void;
extern fn ImGui_GetColumnsCount() callconv(.c) c_int;
extern fn ImGui_BeginTabBar([*c]const u8, TabBarFlags, ) callconv(.c) bool;
extern fn ImGui_EndTabBar() callconv(.c) void;
extern fn ImGui_BeginTabItem([*c]const u8, ?*bool, TabItemFlags, ) callconv(.c) bool;
extern fn ImGui_EndTabItem() callconv(.c) void;
extern fn ImGui_TabItemButton([*c]const u8, TabItemFlags, ) callconv(.c) bool;
extern fn ImGui_SetTabItemClosed([*c]const u8, ) callconv(.c) void;
extern fn ImGui_DockSpace(ID, ) callconv(.c) ID;
extern fn ImGui_DockSpaceEx(ID, Vec2, DockNodeFlags, ?*const WindowClass, ) callconv(.c) ID;
extern fn ImGui_DockSpaceOverViewport() callconv(.c) ID;
extern fn ImGui_DockSpaceOverViewportEx(ID, ?*const Viewport, DockNodeFlags, ?*const WindowClass, ) callconv(.c) ID;
extern fn ImGui_SetNextWindowDockID(ID, Cond, ) callconv(.c) void;
extern fn ImGui_SetNextWindowClass(*const WindowClass, ) callconv(.c) void;
extern fn ImGui_GetWindowDockID() callconv(.c) ID;
extern fn ImGui_IsWindowDocked() callconv(.c) bool;
extern fn ImGui_LogToTTY(c_int, ) callconv(.c) void;
extern fn ImGui_LogToFile(c_int, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_LogToClipboard(c_int, ) callconv(.c) void;
extern fn ImGui_LogFinish() callconv(.c) void;
extern fn ImGui_LogButtons() callconv(.c) void;
extern fn ImGui_LogText([*c]const u8, ..., ) callconv(.c) void;
extern fn ImGui_BeginDragDropSource(DragDropFlags, ) callconv(.c) bool;
extern fn ImGui_SetDragDropPayload([*c]const u8, *const anyopaque, usize, Cond, ) callconv(.c) bool;
extern fn ImGui_EndDragDropSource() callconv(.c) void;
extern fn ImGui_BeginDragDropTarget() callconv(.c) bool;
extern fn ImGui_AcceptDragDropPayload([*c]const u8, DragDropFlags, ) callconv(.c) ?*const Payload;
extern fn ImGui_EndDragDropTarget() callconv(.c) void;
extern fn ImGui_GetDragDropPayload() callconv(.c) ?*const Payload;
extern fn ImGui_BeginDisabled(bool, ) callconv(.c) void;
extern fn ImGui_EndDisabled() callconv(.c) void;
extern fn ImGui_PushClipRect(Vec2, Vec2, bool, ) callconv(.c) void;
extern fn ImGui_PopClipRect() callconv(.c) void;
extern fn ImGui_SetItemDefaultFocus() callconv(.c) void;
extern fn ImGui_SetKeyboardFocusHere() callconv(.c) void;
extern fn ImGui_SetKeyboardFocusHereEx(c_int, ) callconv(.c) void;
extern fn ImGui_SetNavCursorVisible(bool, ) callconv(.c) void;
extern fn ImGui_SetNextItemAllowOverlap() callconv(.c) void;
extern fn ImGui_IsItemHovered(HoveredFlags, ) callconv(.c) bool;
extern fn ImGui_IsItemActive() callconv(.c) bool;
extern fn ImGui_IsItemFocused() callconv(.c) bool;
extern fn ImGui_IsItemClicked() callconv(.c) bool;
extern fn ImGui_IsItemClickedEx(MouseButton, ) callconv(.c) bool;
extern fn ImGui_IsItemVisible() callconv(.c) bool;
extern fn ImGui_IsItemEdited() callconv(.c) bool;
extern fn ImGui_IsItemActivated() callconv(.c) bool;
extern fn ImGui_IsItemDeactivated() callconv(.c) bool;
extern fn ImGui_IsItemDeactivatedAfterEdit() callconv(.c) bool;
extern fn ImGui_IsItemToggledOpen() callconv(.c) bool;
extern fn ImGui_IsAnyItemHovered() callconv(.c) bool;
extern fn ImGui_IsAnyItemActive() callconv(.c) bool;
extern fn ImGui_IsAnyItemFocused() callconv(.c) bool;
extern fn ImGui_GetItemID() callconv(.c) ID;
extern fn ImGui_GetItemRectMin() callconv(.c) Vec2;
extern fn ImGui_GetItemRectMax() callconv(.c) Vec2;
extern fn ImGui_GetItemRectSize() callconv(.c) Vec2;
extern fn ImGui_GetMainViewport() callconv(.c) ?*Viewport;
extern fn ImGui_GetBackgroundDrawList() callconv(.c) ?*DrawList;
extern fn ImGui_GetBackgroundDrawListEx(?*Viewport, ) callconv(.c) ?*DrawList;
extern fn ImGui_GetForegroundDrawList() callconv(.c) ?*DrawList;
extern fn ImGui_GetForegroundDrawListEx(?*Viewport, ) callconv(.c) ?*DrawList;
extern fn ImGui_IsRectVisibleBySize(Vec2, ) callconv(.c) bool;
extern fn ImGui_IsRectVisible(Vec2, Vec2, ) callconv(.c) bool;
extern fn ImGui_GetTime() callconv(.c) f64;
extern fn ImGui_GetFrameCount() callconv(.c) c_int;
extern fn ImGui_GetDrawListSharedData() callconv(.c) ?*DrawListSharedData;
extern fn ImGui_GetStyleColorName(Col, ) callconv(.c) [*c]const u8;
extern fn ImGui_SetStateStorage(*Storage, ) callconv(.c) void;
extern fn ImGui_GetStateStorage() callconv(.c) ?*Storage;
extern fn ImGui_CalcTextSize([*c]const u8, ) callconv(.c) Vec2;
extern fn ImGui_CalcTextSizeEx([*c]const u8, [*c]const u8, bool, f32, ) callconv(.c) Vec2;
extern fn ImGui_ColorConvertU32ToFloat4(U32, ) callconv(.c) Vec4;
extern fn ImGui_ColorConvertFloat4ToU32(Vec4, ) callconv(.c) U32;
extern fn ImGui_ColorConvertRGBtoHSV(f32, f32, f32, *f32, *f32, *f32, ) callconv(.c) void;
extern fn ImGui_ColorConvertHSVtoRGB(f32, f32, f32, *f32, *f32, *f32, ) callconv(.c) void;
extern fn ImGui_IsKeyDown(Key, ) callconv(.c) bool;
extern fn ImGui_IsKeyPressed(Key, ) callconv(.c) bool;
extern fn ImGui_IsKeyPressedEx(Key, bool, ) callconv(.c) bool;
extern fn ImGui_IsKeyReleased(Key, ) callconv(.c) bool;
extern fn ImGui_IsKeyChordPressed(KeyChord, ) callconv(.c) bool;
extern fn ImGui_GetKeyPressedAmount(Key, f32, f32, ) callconv(.c) c_int;
extern fn ImGui_GetKeyName(Key, ) callconv(.c) [*c]const u8;
extern fn ImGui_SetNextFrameWantCaptureKeyboard(bool, ) callconv(.c) void;
extern fn ImGui_Shortcut(KeyChord, InputFlags, ) callconv(.c) bool;
extern fn ImGui_SetNextItemShortcut(KeyChord, InputFlags, ) callconv(.c) void;
extern fn ImGui_SetItemKeyOwner(Key, ) callconv(.c) void;
extern fn ImGui_IsMouseDown(MouseButton, ) callconv(.c) bool;
extern fn ImGui_IsMouseClicked(MouseButton, ) callconv(.c) bool;
extern fn ImGui_IsMouseClickedEx(MouseButton, bool, ) callconv(.c) bool;
extern fn ImGui_IsMouseReleased(MouseButton, ) callconv(.c) bool;
extern fn ImGui_IsMouseDoubleClicked(MouseButton, ) callconv(.c) bool;
extern fn ImGui_IsMouseReleasedWithDelay(MouseButton, f32, ) callconv(.c) bool;
extern fn ImGui_GetMouseClickedCount(MouseButton, ) callconv(.c) c_int;
extern fn ImGui_IsMouseHoveringRect(Vec2, Vec2, ) callconv(.c) bool;
extern fn ImGui_IsMouseHoveringRectEx(Vec2, Vec2, bool, ) callconv(.c) bool;
extern fn ImGui_IsMousePosValid(?*const Vec2, ) callconv(.c) bool;
extern fn ImGui_IsAnyMouseDown() callconv(.c) bool;
extern fn ImGui_GetMousePos() callconv(.c) Vec2;
extern fn ImGui_GetMousePosOnOpeningCurrentPopup() callconv(.c) Vec2;
extern fn ImGui_IsMouseDragging(MouseButton, f32, ) callconv(.c) bool;
extern fn ImGui_GetMouseDragDelta(MouseButton, f32, ) callconv(.c) Vec2;
extern fn ImGui_ResetMouseDragDelta() callconv(.c) void;
extern fn ImGui_ResetMouseDragDeltaEx(MouseButton, ) callconv(.c) void;
extern fn ImGui_GetMouseCursor() callconv(.c) MouseCursor;
extern fn ImGui_SetMouseCursor(MouseCursor, ) callconv(.c) void;
extern fn ImGui_SetNextFrameWantCaptureMouse(bool, ) callconv(.c) void;
extern fn ImGui_GetClipboardText() callconv(.c) [*c]const u8;
extern fn ImGui_SetClipboardText([*c]const u8, ) callconv(.c) void;
extern fn ImGui_LoadIniSettingsFromDisk([*c]const u8, ) callconv(.c) void;
extern fn ImGui_LoadIniSettingsFromMemory([*c]const u8, usize, ) callconv(.c) void;
extern fn ImGui_SaveIniSettingsToDisk([*c]const u8, ) callconv(.c) void;
extern fn ImGui_SaveIniSettingsToMemory(?*usize, ) callconv(.c) [*c]const u8;
extern fn ImGui_DebugTextEncoding([*c]const u8, ) callconv(.c) void;
extern fn ImGui_DebugFlashStyleColor(Col, ) callconv(.c) void;
extern fn ImGui_DebugStartItemPicker() callconv(.c) void;
extern fn ImGui_DebugCheckVersionAndDataLayout([*c]const u8, usize, usize, usize, usize, usize, usize, ) callconv(.c) bool;
extern fn ImGui_DebugLog([*c]const u8, ..., ) callconv(.c) void;
extern fn ImGui_SetAllocatorFunctions(MemAllocFunc, MemFreeFunc, ?*anyopaque, ) callconv(.c) void;
extern fn ImGui_GetAllocatorFunctions(*MemAllocFunc, *MemFreeFunc, *?*anyopaque, ) callconv(.c) void;
extern fn ImGui_MemAlloc(usize, ) callconv(.c) ?*anyopaque;
extern fn ImGui_MemFree(*anyopaque, ) callconv(.c) void;
extern fn ImGui_UpdatePlatformWindows() callconv(.c) void;
extern fn ImGui_RenderPlatformWindowsDefault() callconv(.c) void;
extern fn ImGui_RenderPlatformWindowsDefaultEx(?*anyopaque, ?*anyopaque, ) callconv(.c) void;
extern fn ImGui_DestroyPlatformWindows() callconv(.c) void;
extern fn ImGui_FindViewportByID(ID, ) callconv(.c) ?*Viewport;
extern fn ImGui_FindViewportByPlatformHandle(*anyopaque, ) callconv(.c) ?*Viewport;
extern fn ImVector_Construct(*anyopaque, ) callconv(.c) void;
extern fn ImVector_Destruct(*anyopaque, ) callconv(.c) void;
extern fn ImGuiPlatformIO_SetPlatform_GetWindowWorkAreaInsets(*const fn([*c]Viewport, [*c]Vec4, ) callconv(.c) void, ) callconv(.c) void;
extern fn ImGuiPlatformIO_SetPlatform_GetWindowFramebufferScale(*const fn([*c]Viewport, [*c]Vec2, ) callconv(.c) void, ) callconv(.c) void;
extern fn ImGuiPlatformIO_SetPlatform_GetWindowPos(*const fn([*c]Viewport, [*c]Vec2, ) callconv(.c) void, ) callconv(.c) void;
extern fn ImGuiPlatformIO_SetPlatform_GetWindowSize(*const fn([*c]Viewport, [*c]Vec2, ) callconv(.c) void, ) callconv(.c) void;
extern fn ImGuiStyle_ScaleAllSizes(*Style, f32, ) callconv(.c) void;
extern fn ImGuiIO_AddKeyEvent(*IO, Key, bool, ) callconv(.c) void;
extern fn ImGuiIO_AddKeyAnalogEvent(*IO, Key, bool, f32, ) callconv(.c) void;
extern fn ImGuiIO_AddMousePosEvent(*IO, f32, f32, ) callconv(.c) void;
extern fn ImGuiIO_AddMouseButtonEvent(*IO, c_int, bool, ) callconv(.c) void;
extern fn ImGuiIO_AddMouseWheelEvent(*IO, f32, f32, ) callconv(.c) void;
extern fn ImGuiIO_AddMouseSourceEvent(*IO, MouseSource, ) callconv(.c) void;
extern fn ImGuiIO_AddMouseViewportEvent(*IO, ID, ) callconv(.c) void;
extern fn ImGuiIO_AddFocusEvent(*IO, bool, ) callconv(.c) void;
extern fn ImGuiIO_AddInputCharacter(*IO, c_uint, ) callconv(.c) void;
extern fn ImGuiIO_AddInputCharacterUTF16(*IO, Wchar16, ) callconv(.c) void;
extern fn ImGuiIO_AddInputCharactersUTF8(*IO, [*c]const u8, ) callconv(.c) void;
extern fn ImGuiIO_SetKeyEventNativeData(*IO, Key, c_int, c_int, ) callconv(.c) void;
extern fn ImGuiIO_SetKeyEventNativeDataEx(*IO, Key, c_int, c_int, c_int, ) callconv(.c) void;
extern fn ImGuiIO_SetAppAcceptingEvents(*IO, bool, ) callconv(.c) void;
extern fn ImGuiIO_ClearEventsQueue(*IO, ) callconv(.c) void;
extern fn ImGuiIO_ClearInputKeys(*IO, ) callconv(.c) void;
extern fn ImGuiIO_ClearInputMouse(*IO, ) callconv(.c) void;
extern fn ImGuiInputTextCallbackData_DeleteChars(*InputTextCallbackData, c_int, c_int, ) callconv(.c) void;
extern fn ImGuiInputTextCallbackData_InsertChars(*InputTextCallbackData, c_int, [*c]const u8, [*c]const u8, ) callconv(.c) void;
extern fn ImGuiInputTextCallbackData_SelectAll(*InputTextCallbackData, ) callconv(.c) void;
extern fn ImGuiInputTextCallbackData_ClearSelection(*InputTextCallbackData, ) callconv(.c) void;
extern fn ImGuiInputTextCallbackData_HasSelection(*const InputTextCallbackData, ) callconv(.c) bool;
extern fn ImGuiPayload_Clear(*Payload, ) callconv(.c) void;
extern fn ImGuiPayload_IsDataType(*const Payload, [*c]const u8, ) callconv(.c) bool;
extern fn ImGuiPayload_IsPreview(*const Payload, ) callconv(.c) bool;
extern fn ImGuiPayload_IsDelivery(*const Payload, ) callconv(.c) bool;
extern fn ImGuiTextFilter_ImGuiTextRange_empty(*const TextFilterImGuiTextRange, ) callconv(.c) bool;
extern fn ImGuiTextFilter_ImGuiTextRange_split(*const TextFilterImGuiTextRange, u8, *VectorImGuiTextRange, ) callconv(.c) void;
extern fn ImGuiTextFilter_Draw(*TextFilter, [*c]const u8, f32, ) callconv(.c) bool;
extern fn ImGuiTextFilter_PassFilter(*const TextFilter, [*c]const u8, [*c]const u8, ) callconv(.c) bool;
extern fn ImGuiTextFilter_Build(*TextFilter, ) callconv(.c) void;
extern fn ImGuiTextFilter_Clear(*TextFilter, ) callconv(.c) void;
extern fn ImGuiTextFilter_IsActive(*const TextFilter, ) callconv(.c) bool;
extern fn ImGuiTextBuffer_begin(*const TextBuffer, ) callconv(.c) [*c]const u8;
extern fn ImGuiTextBuffer_end(*const TextBuffer, ) callconv(.c) [*c]const u8;
extern fn ImGuiTextBuffer_size(*const TextBuffer, ) callconv(.c) c_int;
extern fn ImGuiTextBuffer_empty(*const TextBuffer, ) callconv(.c) bool;
extern fn ImGuiTextBuffer_clear(*TextBuffer, ) callconv(.c) void;
extern fn ImGuiTextBuffer_resize(*TextBuffer, c_int, ) callconv(.c) void;
extern fn ImGuiTextBuffer_reserve(*TextBuffer, c_int, ) callconv(.c) void;
extern fn ImGuiTextBuffer_c_str(*const TextBuffer, ) callconv(.c) [*c]const u8;
extern fn ImGuiTextBuffer_append(*TextBuffer, [*c]const u8, [*c]const u8, ) callconv(.c) void;
extern fn ImGuiTextBuffer_appendf(*TextBuffer, [*c]const u8, ..., ) callconv(.c) void;
extern fn ImGuiStorage_Clear(*Storage, ) callconv(.c) void;
extern fn ImGuiStorage_GetInt(*const Storage, ID, c_int, ) callconv(.c) c_int;
extern fn ImGuiStorage_SetInt(*Storage, ID, c_int, ) callconv(.c) void;
extern fn ImGuiStorage_GetBool(*const Storage, ID, bool, ) callconv(.c) bool;
extern fn ImGuiStorage_SetBool(*Storage, ID, bool, ) callconv(.c) void;
extern fn ImGuiStorage_GetFloat(*const Storage, ID, f32, ) callconv(.c) f32;
extern fn ImGuiStorage_SetFloat(*Storage, ID, f32, ) callconv(.c) void;
extern fn ImGuiStorage_GetVoidPtr(*const Storage, ID, ) callconv(.c) ?*anyopaque;
extern fn ImGuiStorage_SetVoidPtr(*Storage, ID, *anyopaque, ) callconv(.c) void;
extern fn ImGuiStorage_GetIntRef(*Storage, ID, c_int, ) callconv(.c) ?*c_int;
extern fn ImGuiStorage_GetBoolRef(*Storage, ID, bool, ) callconv(.c) ?*bool;
extern fn ImGuiStorage_GetFloatRef(*Storage, ID, f32, ) callconv(.c) ?*f32;
extern fn ImGuiStorage_GetVoidPtrRef(*Storage, ID, ?*anyopaque, ) callconv(.c) ?*?*anyopaque;
extern fn ImGuiStorage_BuildSortByKey(*Storage, ) callconv(.c) void;
extern fn ImGuiStorage_SetAllInt(*Storage, c_int, ) callconv(.c) void;
extern fn ImGuiListClipper_Begin(*ListClipper, c_int, f32, ) callconv(.c) void;
extern fn ImGuiListClipper_End(*ListClipper, ) callconv(.c) void;
extern fn ImGuiListClipper_Step(*ListClipper, ) callconv(.c) bool;
extern fn ImGuiListClipper_IncludeItemByIndex(*ListClipper, c_int, ) callconv(.c) void;
extern fn ImGuiListClipper_IncludeItemsByIndex(*ListClipper, c_int, c_int, ) callconv(.c) void;
extern fn ImGuiListClipper_SeekCursorForItem(*ListClipper, c_int, ) callconv(.c) void;
extern fn ImColor_SetHSV(*Color, f32, f32, f32, f32, ) callconv(.c) void;
extern fn ImColor_HSV(f32, f32, f32, f32, ) callconv(.c) Color;
extern fn ImGuiSelectionBasicStorage_ApplyRequests(*SelectionBasicStorage, *MultiSelectIO, ) callconv(.c) void;
extern fn ImGuiSelectionBasicStorage_Contains(*const SelectionBasicStorage, ID, ) callconv(.c) bool;
extern fn ImGuiSelectionBasicStorage_Clear(*SelectionBasicStorage, ) callconv(.c) void;
extern fn ImGuiSelectionBasicStorage_Swap(*SelectionBasicStorage, *SelectionBasicStorage, ) callconv(.c) void;
extern fn ImGuiSelectionBasicStorage_SetItemSelected(*SelectionBasicStorage, ID, bool, ) callconv(.c) void;
extern fn ImGuiSelectionBasicStorage_GetNextSelectedItem(*SelectionBasicStorage, *?*anyopaque, *ID, ) callconv(.c) bool;
extern fn ImGuiSelectionBasicStorage_GetStorageIdFromIndex(*SelectionBasicStorage, c_int, ) callconv(.c) ID;
extern fn ImGuiSelectionExternalStorage_ApplyRequests(*SelectionExternalStorage, *MultiSelectIO, ) callconv(.c) void;
extern fn ImDrawCmd_GetTexID(*const DrawCmd, ) callconv(.c) TextureID;
extern fn ImDrawListSplitter_Clear(*DrawListSplitter, ) callconv(.c) void;
extern fn ImDrawListSplitter_ClearFreeMemory(*DrawListSplitter, ) callconv(.c) void;
extern fn ImDrawListSplitter_Split(*DrawListSplitter, *DrawList, c_int, ) callconv(.c) void;
extern fn ImDrawListSplitter_Merge(*DrawListSplitter, *DrawList, ) callconv(.c) void;
extern fn ImDrawListSplitter_SetCurrentChannel(*DrawListSplitter, *DrawList, c_int, ) callconv(.c) void;
extern fn ImDrawList_PushClipRect(*DrawList, Vec2, Vec2, bool, ) callconv(.c) void;
extern fn ImDrawList_PushClipRectFullScreen(*DrawList, ) callconv(.c) void;
extern fn ImDrawList_PopClipRect(*DrawList, ) callconv(.c) void;
extern fn ImDrawList_PushTexture(*DrawList, TextureRef, ) callconv(.c) void;
extern fn ImDrawList_PopTexture(*DrawList, ) callconv(.c) void;
extern fn ImDrawList_GetClipRectMin(*const DrawList, ) callconv(.c) Vec2;
extern fn ImDrawList_GetClipRectMax(*const DrawList, ) callconv(.c) Vec2;
extern fn ImDrawList_AddLine(*DrawList, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_AddLineEx(*DrawList, Vec2, Vec2, U32, f32, ) callconv(.c) void;
extern fn ImDrawList_AddRect(*DrawList, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_AddRectEx(*DrawList, Vec2, Vec2, U32, f32, DrawFlags, f32, ) callconv(.c) void;
extern fn ImDrawList_AddRectFilled(*DrawList, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_AddRectFilledEx(*DrawList, Vec2, Vec2, U32, f32, DrawFlags, ) callconv(.c) void;
extern fn ImDrawList_AddRectFilledMultiColor(*DrawList, Vec2, Vec2, U32, U32, U32, U32, ) callconv(.c) void;
extern fn ImDrawList_AddQuad(*DrawList, Vec2, Vec2, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_AddQuadEx(*DrawList, Vec2, Vec2, Vec2, Vec2, U32, f32, ) callconv(.c) void;
extern fn ImDrawList_AddQuadFilled(*DrawList, Vec2, Vec2, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_AddTriangle(*DrawList, Vec2, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_AddTriangleEx(*DrawList, Vec2, Vec2, Vec2, U32, f32, ) callconv(.c) void;
extern fn ImDrawList_AddTriangleFilled(*DrawList, Vec2, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_AddCircle(*DrawList, Vec2, f32, U32, ) callconv(.c) void;
extern fn ImDrawList_AddCircleEx(*DrawList, Vec2, f32, U32, c_int, f32, ) callconv(.c) void;
extern fn ImDrawList_AddCircleFilled(*DrawList, Vec2, f32, U32, c_int, ) callconv(.c) void;
extern fn ImDrawList_AddNgon(*DrawList, Vec2, f32, U32, c_int, ) callconv(.c) void;
extern fn ImDrawList_AddNgonEx(*DrawList, Vec2, f32, U32, c_int, f32, ) callconv(.c) void;
extern fn ImDrawList_AddNgonFilled(*DrawList, Vec2, f32, U32, c_int, ) callconv(.c) void;
extern fn ImDrawList_AddEllipse(*DrawList, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_AddEllipseEx(*DrawList, Vec2, Vec2, U32, f32, c_int, f32, ) callconv(.c) void;
extern fn ImDrawList_AddEllipseFilled(*DrawList, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_AddEllipseFilledEx(*DrawList, Vec2, Vec2, U32, f32, c_int, ) callconv(.c) void;
extern fn ImDrawList_AddText(*DrawList, Vec2, U32, [*c]const u8, ) callconv(.c) void;
extern fn ImDrawList_AddTextEx(*DrawList, Vec2, U32, [*c]const u8, [*c]const u8, ) callconv(.c) void;
extern fn ImDrawList_AddTextImFontPtr(*DrawList, *Font, f32, Vec2, U32, [*c]const u8, ) callconv(.c) void;
extern fn ImDrawList_AddTextImFontPtrEx(*DrawList, *Font, f32, Vec2, U32, [*c]const u8, [*c]const u8, f32, ?*const Vec4, ) callconv(.c) void;
extern fn ImDrawList_AddBezierCubic(*DrawList, Vec2, Vec2, Vec2, Vec2, U32, f32, c_int, ) callconv(.c) void;
extern fn ImDrawList_AddBezierQuadratic(*DrawList, Vec2, Vec2, Vec2, U32, f32, c_int, ) callconv(.c) void;
extern fn ImDrawList_AddPolyline(*DrawList, *const Vec2, c_int, U32, DrawFlags, f32, ) callconv(.c) void;
extern fn ImDrawList_AddConvexPolyFilled(*DrawList, *const Vec2, c_int, U32, ) callconv(.c) void;
extern fn ImDrawList_AddConcavePolyFilled(*DrawList, *const Vec2, c_int, U32, ) callconv(.c) void;
extern fn ImDrawList_AddImage(*DrawList, TextureRef, Vec2, Vec2, ) callconv(.c) void;
extern fn ImDrawList_AddImageEx(*DrawList, TextureRef, Vec2, Vec2, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_AddImageQuad(*DrawList, TextureRef, Vec2, Vec2, Vec2, Vec2, ) callconv(.c) void;
extern fn ImDrawList_AddImageQuadEx(*DrawList, TextureRef, Vec2, Vec2, Vec2, Vec2, Vec2, Vec2, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_AddImageRounded(*DrawList, TextureRef, Vec2, Vec2, Vec2, Vec2, U32, f32, DrawFlags, ) callconv(.c) void;
extern fn ImDrawList_PathClear(*DrawList, ) callconv(.c) void;
extern fn ImDrawList_PathLineTo(*DrawList, Vec2, ) callconv(.c) void;
extern fn ImDrawList_PathLineToMergeDuplicate(*DrawList, Vec2, ) callconv(.c) void;
extern fn ImDrawList_PathFillConvex(*DrawList, U32, ) callconv(.c) void;
extern fn ImDrawList_PathFillConcave(*DrawList, U32, ) callconv(.c) void;
extern fn ImDrawList_PathStroke(*DrawList, U32, DrawFlags, f32, ) callconv(.c) void;
extern fn ImDrawList_PathArcTo(*DrawList, Vec2, f32, f32, f32, c_int, ) callconv(.c) void;
extern fn ImDrawList_PathArcToFast(*DrawList, Vec2, f32, c_int, c_int, ) callconv(.c) void;
extern fn ImDrawList_PathEllipticalArcTo(*DrawList, Vec2, Vec2, f32, f32, f32, ) callconv(.c) void;
extern fn ImDrawList_PathEllipticalArcToEx(*DrawList, Vec2, Vec2, f32, f32, f32, c_int, ) callconv(.c) void;
extern fn ImDrawList_PathBezierCubicCurveTo(*DrawList, Vec2, Vec2, Vec2, c_int, ) callconv(.c) void;
extern fn ImDrawList_PathBezierQuadraticCurveTo(*DrawList, Vec2, Vec2, c_int, ) callconv(.c) void;
extern fn ImDrawList_PathRect(*DrawList, Vec2, Vec2, f32, DrawFlags, ) callconv(.c) void;
extern fn ImDrawList_AddCallback(*DrawList, DrawCallback, *anyopaque, ) callconv(.c) void;
extern fn ImDrawList_AddCallbackEx(*DrawList, DrawCallback, *anyopaque, usize, ) callconv(.c) void;
extern fn ImDrawList_AddDrawCmd(*DrawList, ) callconv(.c) void;
extern fn ImDrawList_CloneOutput(*const DrawList, ) callconv(.c) ?*DrawList;
extern fn ImDrawList_ChannelsSplit(*DrawList, c_int, ) callconv(.c) void;
extern fn ImDrawList_ChannelsMerge(*DrawList, ) callconv(.c) void;
extern fn ImDrawList_ChannelsSetCurrent(*DrawList, c_int, ) callconv(.c) void;
extern fn ImDrawList_PrimReserve(*DrawList, c_int, c_int, ) callconv(.c) void;
extern fn ImDrawList_PrimUnreserve(*DrawList, c_int, c_int, ) callconv(.c) void;
extern fn ImDrawList_PrimRect(*DrawList, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_PrimRectUV(*DrawList, Vec2, Vec2, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_PrimQuadUV(*DrawList, Vec2, Vec2, Vec2, Vec2, Vec2, Vec2, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_PrimWriteVtx(*DrawList, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList_PrimWriteIdx(*DrawList, DrawIdx, ) callconv(.c) void;
extern fn ImDrawList_PrimVtx(*DrawList, Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImDrawList__SetDrawListSharedData(*DrawList, *DrawListSharedData, ) callconv(.c) void;
extern fn ImDrawList__ResetForNewFrame(*DrawList, ) callconv(.c) void;
extern fn ImDrawList__ClearFreeMemory(*DrawList, ) callconv(.c) void;
extern fn ImDrawList__PopUnusedDrawCmd(*DrawList, ) callconv(.c) void;
extern fn ImDrawList__TryMergeDrawCmds(*DrawList, ) callconv(.c) void;
extern fn ImDrawList__OnChangedClipRect(*DrawList, ) callconv(.c) void;
extern fn ImDrawList__OnChangedTexture(*DrawList, ) callconv(.c) void;
extern fn ImDrawList__OnChangedVtxOffset(*DrawList, ) callconv(.c) void;
extern fn ImDrawList__SetTexture(*DrawList, TextureRef, ) callconv(.c) void;
extern fn ImDrawList__CalcCircleAutoSegmentCount(*const DrawList, f32, ) callconv(.c) c_int;
extern fn ImDrawList__PathArcToFastEx(*DrawList, Vec2, f32, c_int, c_int, c_int, ) callconv(.c) void;
extern fn ImDrawList__PathArcToN(*DrawList, Vec2, f32, f32, f32, c_int, ) callconv(.c) void;
extern fn ImDrawData_Clear(*DrawData, ) callconv(.c) void;
extern fn ImDrawData_AddDrawList(*DrawData, *DrawList, ) callconv(.c) void;
extern fn ImDrawData_DeIndexAllBuffers(*DrawData, ) callconv(.c) void;
extern fn ImDrawData_ScaleClipRects(*DrawData, Vec2, ) callconv(.c) void;
extern fn ImTextureData_Create(*TextureData, TextureFormat, c_int, c_int, ) callconv(.c) void;
extern fn ImTextureData_DestroyPixels(*TextureData, ) callconv(.c) void;
extern fn ImTextureData_GetPixels(*TextureData, ) callconv(.c) ?*anyopaque;
extern fn ImTextureData_GetPixelsAt(*TextureData, c_int, c_int, ) callconv(.c) ?*anyopaque;
extern fn ImTextureData_GetSizeInBytes(*const TextureData, ) callconv(.c) c_int;
extern fn ImTextureData_GetPitch(*const TextureData, ) callconv(.c) c_int;
extern fn ImTextureData_GetTexRef(*TextureData, ) callconv(.c) TextureRef;
extern fn ImTextureData_GetTexID(*const TextureData, ) callconv(.c) TextureID;
extern fn ImTextureData_SetTexID(*TextureData, TextureID, ) callconv(.c) void;
extern fn ImTextureData_SetStatus(*TextureData, TextureStatus, ) callconv(.c) void;
extern fn ImFontGlyphRangesBuilder_Clear(*FontGlyphRangesBuilder, ) callconv(.c) void;
extern fn ImFontGlyphRangesBuilder_GetBit(*const FontGlyphRangesBuilder, usize, ) callconv(.c) bool;
extern fn ImFontGlyphRangesBuilder_SetBit(*FontGlyphRangesBuilder, usize, ) callconv(.c) void;
extern fn ImFontGlyphRangesBuilder_AddChar(*FontGlyphRangesBuilder, Wchar, ) callconv(.c) void;
extern fn ImFontGlyphRangesBuilder_AddText(*FontGlyphRangesBuilder, [*c]const u8, [*c]const u8, ) callconv(.c) void;
extern fn ImFontGlyphRangesBuilder_AddRanges(*FontGlyphRangesBuilder, *const Wchar, ) callconv(.c) void;
extern fn ImFontGlyphRangesBuilder_BuildRanges(*FontGlyphRangesBuilder, *VectorImWchar, ) callconv(.c) void;
extern fn ImFontAtlas_AddFont(*FontAtlas, *const FontConfig, ) callconv(.c) ?*Font;
extern fn ImFontAtlas_AddFontDefault(*FontAtlas, ?*const FontConfig, ) callconv(.c) ?*Font;
extern fn ImFontAtlas_AddFontFromFileTTF(*FontAtlas, [*c]const u8, f32, ?*const FontConfig, ?*const Wchar, ) callconv(.c) ?*Font;
extern fn ImFontAtlas_AddFontFromMemoryTTF(*FontAtlas, *anyopaque, c_int, f32, ?*const FontConfig, ?*const Wchar, ) callconv(.c) ?*Font;
extern fn ImFontAtlas_AddFontFromMemoryCompressedTTF(*FontAtlas, *const anyopaque, c_int, f32, ?*const FontConfig, ?*const Wchar, ) callconv(.c) ?*Font;
extern fn ImFontAtlas_AddFontFromMemoryCompressedBase85TTF(*FontAtlas, [*c]const u8, f32, ?*const FontConfig, ?*const Wchar, ) callconv(.c) ?*Font;
extern fn ImFontAtlas_RemoveFont(*FontAtlas, *Font, ) callconv(.c) void;
extern fn ImFontAtlas_Clear(*FontAtlas, ) callconv(.c) void;
extern fn ImFontAtlas_CompactCache(*FontAtlas, ) callconv(.c) void;
extern fn ImFontAtlas_SetFontLoader(*FontAtlas, *const FontLoader, ) callconv(.c) void;
extern fn ImFontAtlas_ClearInputData(*FontAtlas, ) callconv(.c) void;
extern fn ImFontAtlas_ClearFonts(*FontAtlas, ) callconv(.c) void;
extern fn ImFontAtlas_ClearTexData(*FontAtlas, ) callconv(.c) void;
extern fn ImFontAtlas_GetGlyphRangesDefault(*FontAtlas, ) callconv(.c) ?*const Wchar;
extern fn ImFontAtlas_AddCustomRect(*FontAtlas, c_int, c_int, ?*FontAtlasRect, ) callconv(.c) FontAtlasRectId;
extern fn ImFontAtlas_RemoveCustomRect(*FontAtlas, FontAtlasRectId, ) callconv(.c) void;
extern fn ImFontAtlas_GetCustomRect(*const FontAtlas, FontAtlasRectId, *FontAtlasRect, ) callconv(.c) bool;
extern fn ImFontBaked_ClearOutputData(*FontBaked, ) callconv(.c) void;
extern fn ImFontBaked_FindGlyph(*FontBaked, Wchar, ) callconv(.c) ?*FontGlyph;
extern fn ImFontBaked_FindGlyphNoFallback(*FontBaked, Wchar, ) callconv(.c) ?*FontGlyph;
extern fn ImFontBaked_GetCharAdvance(*FontBaked, Wchar, ) callconv(.c) f32;
extern fn ImFontBaked_IsGlyphLoaded(*FontBaked, Wchar, ) callconv(.c) bool;
extern fn ImFont_IsGlyphInFont(*Font, Wchar, ) callconv(.c) bool;
extern fn ImFont_IsLoaded(*const Font, ) callconv(.c) bool;
extern fn ImFont_GetDebugName(*const Font, ) callconv(.c) [*c]const u8;
extern fn ImFont_GetFontBaked(*Font, f32, ) callconv(.c) ?*FontBaked;
extern fn ImFont_GetFontBakedEx(*Font, f32, f32, ) callconv(.c) ?*FontBaked;
extern fn ImFont_CalcTextSizeA(*Font, f32, f32, f32, [*c]const u8, ) callconv(.c) Vec2;
extern fn ImFont_CalcTextSizeAEx(*Font, f32, f32, f32, [*c]const u8, [*c]const u8, ?*[*c]const u8, ) callconv(.c) Vec2;
extern fn ImFont_CalcWordWrapPosition(*Font, f32, [*c]const u8, [*c]const u8, f32, ) callconv(.c) [*c]const u8;
extern fn ImFont_RenderChar(*Font, *DrawList, f32, Vec2, U32, Wchar, ) callconv(.c) void;
extern fn ImFont_RenderCharEx(*Font, *DrawList, f32, Vec2, U32, Wchar, ?*const Vec4, ) callconv(.c) void;
extern fn ImFont_RenderText(*Font, *DrawList, f32, Vec2, U32, Vec4, [*c]const u8, [*c]const u8, f32, DrawTextFlags, ) callconv(.c) void;
extern fn ImFont_ClearOutputData(*Font, ) callconv(.c) void;
extern fn ImFont_AddRemapChar(*Font, Wchar, Wchar, ) callconv(.c) void;
extern fn ImFont_IsGlyphRangeUnused(*Font, c_uint, c_uint, ) callconv(.c) bool;
extern fn ImGuiViewport_GetCenter(*const Viewport, ) callconv(.c) Vec2;
extern fn ImGuiViewport_GetWorkCenter(*const Viewport, ) callconv(.c) Vec2;
extern fn ImGuiPlatformIO_ClearPlatformHandlers(*PlatformIO, ) callconv(.c) void;
extern fn ImGuiPlatformIO_ClearRendererHandlers(*PlatformIO, ) callconv(.c) void;
pub const createContext = ImGui_CreateContext;
pub const destroyContext = ImGui_DestroyContext;
pub const getCurrentContext = ImGui_GetCurrentContext;
pub const setCurrentContext = ImGui_SetCurrentContext;
pub const getIO = ImGui_GetIO;
pub const getPlatformIO = ImGui_GetPlatformIO;
pub const getStyle = ImGui_GetStyle;
pub const newFrame = ImGui_NewFrame;
pub const endFrame = ImGui_EndFrame;
pub const render = ImGui_Render;
pub const getDrawData = ImGui_GetDrawData;
pub const showDemoWindow = ImGui_ShowDemoWindow;
pub const showMetricsWindow = ImGui_ShowMetricsWindow;
pub const showDebugLogWindow = ImGui_ShowDebugLogWindow;
pub const showIDStackToolWindow = ImGui_ShowIDStackToolWindow;
pub const showIDStackToolWindowEx = ImGui_ShowIDStackToolWindowEx;
pub const showAboutWindow = ImGui_ShowAboutWindow;
pub const showStyleEditor = ImGui_ShowStyleEditor;
pub const showStyleSelector = ImGui_ShowStyleSelector;
pub const showFontSelector = ImGui_ShowFontSelector;
pub const showUserGuide = ImGui_ShowUserGuide;
pub const getVersion = ImGui_GetVersion;
pub const styleColorsDark = ImGui_StyleColorsDark;
pub const styleColorsLight = ImGui_StyleColorsLight;
pub const styleColorsClassic = ImGui_StyleColorsClassic;
pub const begin = ImGui_Begin;
pub const end = ImGui_End;
pub const beginChild = ImGui_BeginChild;
pub const beginChildID = ImGui_BeginChildID;
pub const endChild = ImGui_EndChild;
pub const isWindowAppearing = ImGui_IsWindowAppearing;
pub const isWindowCollapsed = ImGui_IsWindowCollapsed;
pub const isWindowFocused = ImGui_IsWindowFocused;
pub const isWindowHovered = ImGui_IsWindowHovered;
pub const getWindowDrawList = ImGui_GetWindowDrawList;
pub const getWindowDpiScale = ImGui_GetWindowDpiScale;
pub const getWindowPos = ImGui_GetWindowPos;
pub const getWindowSize = ImGui_GetWindowSize;
pub const getWindowWidth = ImGui_GetWindowWidth;
pub const getWindowHeight = ImGui_GetWindowHeight;
pub const getWindowViewport = ImGui_GetWindowViewport;
pub const setNextWindowPos = ImGui_SetNextWindowPos;
pub const setNextWindowPosEx = ImGui_SetNextWindowPosEx;
pub const setNextWindowSize = ImGui_SetNextWindowSize;
pub const setNextWindowSizeConstraints = ImGui_SetNextWindowSizeConstraints;
pub const setNextWindowContentSize = ImGui_SetNextWindowContentSize;
pub const setNextWindowCollapsed = ImGui_SetNextWindowCollapsed;
pub const setNextWindowFocus = ImGui_SetNextWindowFocus;
pub const setNextWindowScroll = ImGui_SetNextWindowScroll;
pub const setNextWindowBgAlpha = ImGui_SetNextWindowBgAlpha;
pub const setNextWindowViewport = ImGui_SetNextWindowViewport;
pub const setWindowPos = ImGui_SetWindowPos;
pub const setWindowSize = ImGui_SetWindowSize;
pub const setWindowCollapsed = ImGui_SetWindowCollapsed;
pub const setWindowFocus = ImGui_SetWindowFocus;
pub const setWindowPosStr = ImGui_SetWindowPosStr;
pub const setWindowSizeStr = ImGui_SetWindowSizeStr;
pub const setWindowCollapsedStr = ImGui_SetWindowCollapsedStr;
pub const setWindowFocusStr = ImGui_SetWindowFocusStr;
pub const getScrollX = ImGui_GetScrollX;
pub const getScrollY = ImGui_GetScrollY;
pub const setScrollX = ImGui_SetScrollX;
pub const setScrollY = ImGui_SetScrollY;
pub const getScrollMaxX = ImGui_GetScrollMaxX;
pub const getScrollMaxY = ImGui_GetScrollMaxY;
pub const setScrollHereX = ImGui_SetScrollHereX;
pub const setScrollHereY = ImGui_SetScrollHereY;
pub const setScrollFromPosX = ImGui_SetScrollFromPosX;
pub const setScrollFromPosY = ImGui_SetScrollFromPosY;
pub const pushFontFloat = ImGui_PushFontFloat;
pub const popFont = ImGui_PopFont;
pub const getFont = ImGui_GetFont;
pub const getFontSize = ImGui_GetFontSize;
pub const getFontBaked = ImGui_GetFontBaked;
pub const pushStyleColor = ImGui_PushStyleColor;
pub const pushStyleColorImVec4 = ImGui_PushStyleColorImVec4;
pub const popStyleColor = ImGui_PopStyleColor;
pub const popStyleColorEx = ImGui_PopStyleColorEx;
pub const pushStyleVar = ImGui_PushStyleVar;
pub const pushStyleVarImVec2 = ImGui_PushStyleVarImVec2;
pub const pushStyleVarX = ImGui_PushStyleVarX;
pub const pushStyleVarY = ImGui_PushStyleVarY;
pub const popStyleVar = ImGui_PopStyleVar;
pub const popStyleVarEx = ImGui_PopStyleVarEx;
pub const pushItemFlag = ImGui_PushItemFlag;
pub const popItemFlag = ImGui_PopItemFlag;
pub const pushItemWidth = ImGui_PushItemWidth;
pub const popItemWidth = ImGui_PopItemWidth;
pub const setNextItemWidth = ImGui_SetNextItemWidth;
pub const calcItemWidth = ImGui_CalcItemWidth;
pub const pushTextWrapPos = ImGui_PushTextWrapPos;
pub const popTextWrapPos = ImGui_PopTextWrapPos;
pub const getFontTexUvWhitePixel = ImGui_GetFontTexUvWhitePixel;
pub const getColorU32 = ImGui_GetColorU32;
pub const getColorU32Ex = ImGui_GetColorU32Ex;
pub const getColorU32ImVec4 = ImGui_GetColorU32ImVec4;
pub const getColorU32ImU32 = ImGui_GetColorU32ImU32;
pub const getColorU32ImU32Ex = ImGui_GetColorU32ImU32Ex;
pub const getStyleColorVec4 = ImGui_GetStyleColorVec4;
pub const getCursorScreenPos = ImGui_GetCursorScreenPos;
pub const setCursorScreenPos = ImGui_SetCursorScreenPos;
pub const getContentRegionAvail = ImGui_GetContentRegionAvail;
pub const getCursorPos = ImGui_GetCursorPos;
pub const getCursorPosX = ImGui_GetCursorPosX;
pub const getCursorPosY = ImGui_GetCursorPosY;
pub const setCursorPos = ImGui_SetCursorPos;
pub const setCursorPosX = ImGui_SetCursorPosX;
pub const setCursorPosY = ImGui_SetCursorPosY;
pub const getCursorStartPos = ImGui_GetCursorStartPos;
pub const separator = ImGui_Separator;
pub const sameLine = ImGui_SameLine;
pub const sameLineEx = ImGui_SameLineEx;
pub const newLine = ImGui_NewLine;
pub const spacing = ImGui_Spacing;
pub const dummy = ImGui_Dummy;
pub const indent = ImGui_Indent;
pub const indentEx = ImGui_IndentEx;
pub const unindent = ImGui_Unindent;
pub const unindentEx = ImGui_UnindentEx;
pub const beginGroup = ImGui_BeginGroup;
pub const endGroup = ImGui_EndGroup;
pub const alignTextToFramePadding = ImGui_AlignTextToFramePadding;
pub const getTextLineHeight = ImGui_GetTextLineHeight;
pub const getTextLineHeightWithSpacing = ImGui_GetTextLineHeightWithSpacing;
pub const getFrameHeight = ImGui_GetFrameHeight;
pub const getFrameHeightWithSpacing = ImGui_GetFrameHeightWithSpacing;
pub const pushID = ImGui_PushID;
pub const pushIDStr = ImGui_PushIDStr;
pub const pushIDPtr = ImGui_PushIDPtr;
pub const pushIDInt = ImGui_PushIDInt;
pub const popID = ImGui_PopID;
pub const getID = ImGui_GetID;
pub const getIDStr = ImGui_GetIDStr;
pub const getIDPtr = ImGui_GetIDPtr;
pub const getIDInt = ImGui_GetIDInt;
pub const textUnformatted = ImGui_TextUnformatted;
pub const textUnformattedEx = ImGui_TextUnformattedEx;
pub const text = ImGui_Text;
pub const textColored = ImGui_TextColored;
pub const textDisabled = ImGui_TextDisabled;
pub const textWrapped = ImGui_TextWrapped;
pub const labelText = ImGui_LabelText;
pub const bulletText = ImGui_BulletText;
pub const separatorText = ImGui_SeparatorText;
pub const button = ImGui_Button;
pub const buttonEx = ImGui_ButtonEx;
pub const smallButton = ImGui_SmallButton;
pub const invisibleButton = ImGui_InvisibleButton;
pub const arrowButton = ImGui_ArrowButton;
pub const checkbox = ImGui_Checkbox;
pub const checkboxFlagsIntPtr = ImGui_CheckboxFlagsIntPtr;
pub const checkboxFlagsUintPtr = ImGui_CheckboxFlagsUintPtr;
pub const radioButton = ImGui_RadioButton;
pub const radioButtonIntPtr = ImGui_RadioButtonIntPtr;
pub const progressBar = ImGui_ProgressBar;
pub const bullet = ImGui_Bullet;
pub const textLink = ImGui_TextLink;
pub const textLinkOpenURL = ImGui_TextLinkOpenURL;
pub const textLinkOpenURLEx = ImGui_TextLinkOpenURLEx;
pub const image = ImGui_Image;
pub const imageEx = ImGui_ImageEx;
pub const imageWithBg = ImGui_ImageWithBg;
pub const imageWithBgEx = ImGui_ImageWithBgEx;
pub const imageButton = ImGui_ImageButton;
pub const imageButtonEx = ImGui_ImageButtonEx;
pub const beginCombo = ImGui_BeginCombo;
pub const endCombo = ImGui_EndCombo;
pub const comboChar = ImGui_ComboChar;
pub const comboCharEx = ImGui_ComboCharEx;
pub const combo = ImGui_Combo;
pub const comboEx = ImGui_ComboEx;
pub const comboCallback = ImGui_ComboCallback;
pub const comboCallbackEx = ImGui_ComboCallbackEx;
pub const dragFloat = ImGui_DragFloat;
pub const dragFloatEx = ImGui_DragFloatEx;
pub const dragFloat2 = ImGui_DragFloat2;
pub const dragFloat2Ex = ImGui_DragFloat2Ex;
pub const dragFloat3 = ImGui_DragFloat3;
pub const dragFloat3Ex = ImGui_DragFloat3Ex;
pub const dragFloat4 = ImGui_DragFloat4;
pub const dragFloat4Ex = ImGui_DragFloat4Ex;
pub const dragFloatRange2 = ImGui_DragFloatRange2;
pub const dragFloatRange2Ex = ImGui_DragFloatRange2Ex;
pub const dragInt = ImGui_DragInt;
pub const dragIntEx = ImGui_DragIntEx;
pub const dragInt2 = ImGui_DragInt2;
pub const dragInt2Ex = ImGui_DragInt2Ex;
pub const dragInt3 = ImGui_DragInt3;
pub const dragInt3Ex = ImGui_DragInt3Ex;
pub const dragInt4 = ImGui_DragInt4;
pub const dragInt4Ex = ImGui_DragInt4Ex;
pub const dragIntRange2 = ImGui_DragIntRange2;
pub const dragIntRange2Ex = ImGui_DragIntRange2Ex;
pub const dragScalar = ImGui_DragScalar;
pub const dragScalarEx = ImGui_DragScalarEx;
pub const dragScalarN = ImGui_DragScalarN;
pub const dragScalarNEx = ImGui_DragScalarNEx;
pub const sliderFloat = ImGui_SliderFloat;
pub const sliderFloatEx = ImGui_SliderFloatEx;
pub const sliderFloat2 = ImGui_SliderFloat2;
pub const sliderFloat2Ex = ImGui_SliderFloat2Ex;
pub const sliderFloat3 = ImGui_SliderFloat3;
pub const sliderFloat3Ex = ImGui_SliderFloat3Ex;
pub const sliderFloat4 = ImGui_SliderFloat4;
pub const sliderFloat4Ex = ImGui_SliderFloat4Ex;
pub const sliderAngle = ImGui_SliderAngle;
pub const sliderAngleEx = ImGui_SliderAngleEx;
pub const sliderInt = ImGui_SliderInt;
pub const sliderIntEx = ImGui_SliderIntEx;
pub const sliderInt2 = ImGui_SliderInt2;
pub const sliderInt2Ex = ImGui_SliderInt2Ex;
pub const sliderInt3 = ImGui_SliderInt3;
pub const sliderInt3Ex = ImGui_SliderInt3Ex;
pub const sliderInt4 = ImGui_SliderInt4;
pub const sliderInt4Ex = ImGui_SliderInt4Ex;
pub const sliderScalar = ImGui_SliderScalar;
pub const sliderScalarEx = ImGui_SliderScalarEx;
pub const sliderScalarN = ImGui_SliderScalarN;
pub const sliderScalarNEx = ImGui_SliderScalarNEx;
pub const vsliderFloat = ImGui_VSliderFloat;
pub const vsliderFloatEx = ImGui_VSliderFloatEx;
pub const vsliderInt = ImGui_VSliderInt;
pub const vsliderIntEx = ImGui_VSliderIntEx;
pub const vsliderScalar = ImGui_VSliderScalar;
pub const vsliderScalarEx = ImGui_VSliderScalarEx;
pub const inputText = ImGui_InputText;
pub const inputTextEx = ImGui_InputTextEx;
pub const inputTextMultiline = ImGui_InputTextMultiline;
pub const inputTextMultilineEx = ImGui_InputTextMultilineEx;
pub const inputTextWithHint = ImGui_InputTextWithHint;
pub const inputTextWithHintEx = ImGui_InputTextWithHintEx;
pub const inputFloat = ImGui_InputFloat;
pub const inputFloatEx = ImGui_InputFloatEx;
pub const inputFloat2 = ImGui_InputFloat2;
pub const inputFloat2Ex = ImGui_InputFloat2Ex;
pub const inputFloat3 = ImGui_InputFloat3;
pub const inputFloat3Ex = ImGui_InputFloat3Ex;
pub const inputFloat4 = ImGui_InputFloat4;
pub const inputFloat4Ex = ImGui_InputFloat4Ex;
pub const inputInt = ImGui_InputInt;
pub const inputIntEx = ImGui_InputIntEx;
pub const inputInt2 = ImGui_InputInt2;
pub const inputInt3 = ImGui_InputInt3;
pub const inputInt4 = ImGui_InputInt4;
pub const inputDouble = ImGui_InputDouble;
pub const inputDoubleEx = ImGui_InputDoubleEx;
pub const inputScalar = ImGui_InputScalar;
pub const inputScalarEx = ImGui_InputScalarEx;
pub const inputScalarN = ImGui_InputScalarN;
pub const inputScalarNEx = ImGui_InputScalarNEx;
pub const colorEdit3 = ImGui_ColorEdit3;
pub const colorEdit4 = ImGui_ColorEdit4;
pub const colorPicker3 = ImGui_ColorPicker3;
pub const colorPicker4 = ImGui_ColorPicker4;
pub const colorButton = ImGui_ColorButton;
pub const colorButtonEx = ImGui_ColorButtonEx;
pub const setColorEditOptions = ImGui_SetColorEditOptions;
pub const treeNode = ImGui_TreeNode;
pub const treeNodeStr = ImGui_TreeNodeStr;
pub const treeNodePtr = ImGui_TreeNodePtr;
pub const treeNodeEx = ImGui_TreeNodeEx;
pub const treeNodeExStr = ImGui_TreeNodeExStr;
pub const treeNodeExPtr = ImGui_TreeNodeExPtr;
pub const treePush = ImGui_TreePush;
pub const treePushPtr = ImGui_TreePushPtr;
pub const treePop = ImGui_TreePop;
pub const getTreeNodeToLabelSpacing = ImGui_GetTreeNodeToLabelSpacing;
pub const collapsingHeader = ImGui_CollapsingHeader;
pub const collapsingHeaderBoolPtr = ImGui_CollapsingHeaderBoolPtr;
pub const setNextItemOpen = ImGui_SetNextItemOpen;
pub const setNextItemStorageID = ImGui_SetNextItemStorageID;
pub const selectable = ImGui_Selectable;
pub const selectableEx = ImGui_SelectableEx;
pub const selectableBoolPtr = ImGui_SelectableBoolPtr;
pub const selectableBoolPtrEx = ImGui_SelectableBoolPtrEx;
pub const beginMultiSelect = ImGui_BeginMultiSelect;
pub const beginMultiSelectEx = ImGui_BeginMultiSelectEx;
pub const endMultiSelect = ImGui_EndMultiSelect;
pub const setNextItemSelectionUserData = ImGui_SetNextItemSelectionUserData;
pub const isItemToggledSelection = ImGui_IsItemToggledSelection;
pub const beginListBox = ImGui_BeginListBox;
pub const endListBox = ImGui_EndListBox;
pub const listBox = ImGui_ListBox;
pub const listBoxCallback = ImGui_ListBoxCallback;
pub const listBoxCallbackEx = ImGui_ListBoxCallbackEx;
pub const plotLines = ImGui_PlotLines;
pub const plotLinesEx = ImGui_PlotLinesEx;
pub const plotLinesCallback = ImGui_PlotLinesCallback;
pub const plotLinesCallbackEx = ImGui_PlotLinesCallbackEx;
pub const plotHistogram = ImGui_PlotHistogram;
pub const plotHistogramEx = ImGui_PlotHistogramEx;
pub const plotHistogramCallback = ImGui_PlotHistogramCallback;
pub const plotHistogramCallbackEx = ImGui_PlotHistogramCallbackEx;
pub const beginMenuBar = ImGui_BeginMenuBar;
pub const endMenuBar = ImGui_EndMenuBar;
pub const beginMainMenuBar = ImGui_BeginMainMenuBar;
pub const endMainMenuBar = ImGui_EndMainMenuBar;
pub const beginMenu = ImGui_BeginMenu;
pub const beginMenuEx = ImGui_BeginMenuEx;
pub const endMenu = ImGui_EndMenu;
pub const menuItem = ImGui_MenuItem;
pub const menuItemEx = ImGui_MenuItemEx;
pub const menuItemBoolPtr = ImGui_MenuItemBoolPtr;
pub const beginTooltip = ImGui_BeginTooltip;
pub const endTooltip = ImGui_EndTooltip;
pub const setTooltip = ImGui_SetTooltip;
pub const beginItemTooltip = ImGui_BeginItemTooltip;
pub const setItemTooltip = ImGui_SetItemTooltip;
pub const beginPopup = ImGui_BeginPopup;
pub const beginPopupModal = ImGui_BeginPopupModal;
pub const endPopup = ImGui_EndPopup;
pub const openPopup = ImGui_OpenPopup;
pub const openPopupID = ImGui_OpenPopupID;
pub const openPopupOnItemClick = ImGui_OpenPopupOnItemClick;
pub const closeCurrentPopup = ImGui_CloseCurrentPopup;
pub const beginPopupContextItem = ImGui_BeginPopupContextItem;
pub const beginPopupContextItemEx = ImGui_BeginPopupContextItemEx;
pub const beginPopupContextWindow = ImGui_BeginPopupContextWindow;
pub const beginPopupContextWindowEx = ImGui_BeginPopupContextWindowEx;
pub const beginPopupContextVoid = ImGui_BeginPopupContextVoid;
pub const beginPopupContextVoidEx = ImGui_BeginPopupContextVoidEx;
pub const isPopupOpen = ImGui_IsPopupOpen;
pub const beginTable = ImGui_BeginTable;
pub const beginTableEx = ImGui_BeginTableEx;
pub const endTable = ImGui_EndTable;
pub const tableNextRow = ImGui_TableNextRow;
pub const tableNextRowEx = ImGui_TableNextRowEx;
pub const tableNextColumn = ImGui_TableNextColumn;
pub const tableSetColumnIndex = ImGui_TableSetColumnIndex;
pub const tableSetupColumn = ImGui_TableSetupColumn;
pub const tableSetupColumnEx = ImGui_TableSetupColumnEx;
pub const tableSetupScrollFreeze = ImGui_TableSetupScrollFreeze;
pub const tableHeader = ImGui_TableHeader;
pub const tableHeadersRow = ImGui_TableHeadersRow;
pub const tableAngledHeadersRow = ImGui_TableAngledHeadersRow;
pub const tableGetSortSpecs = ImGui_TableGetSortSpecs;
pub const tableGetColumnCount = ImGui_TableGetColumnCount;
pub const tableGetColumnIndex = ImGui_TableGetColumnIndex;
pub const tableGetRowIndex = ImGui_TableGetRowIndex;
pub const tableGetColumnName = ImGui_TableGetColumnName;
pub const tableGetColumnFlags = ImGui_TableGetColumnFlags;
pub const tableSetColumnEnabled = ImGui_TableSetColumnEnabled;
pub const tableGetHoveredColumn = ImGui_TableGetHoveredColumn;
pub const tableSetBgColor = ImGui_TableSetBgColor;
pub const columns = ImGui_Columns;
pub const columnsEx = ImGui_ColumnsEx;
pub const nextColumn = ImGui_NextColumn;
pub const getColumnIndex = ImGui_GetColumnIndex;
pub const getColumnWidth = ImGui_GetColumnWidth;
pub const setColumnWidth = ImGui_SetColumnWidth;
pub const getColumnOffset = ImGui_GetColumnOffset;
pub const setColumnOffset = ImGui_SetColumnOffset;
pub const getColumnsCount = ImGui_GetColumnsCount;
pub const beginTabBar = ImGui_BeginTabBar;
pub const endTabBar = ImGui_EndTabBar;
pub const beginTabItem = ImGui_BeginTabItem;
pub const endTabItem = ImGui_EndTabItem;
pub const tabItemButton = ImGui_TabItemButton;
pub const setTabItemClosed = ImGui_SetTabItemClosed;
pub const dockSpace = ImGui_DockSpace;
pub const dockSpaceEx = ImGui_DockSpaceEx;
pub const dockSpaceOverViewport = ImGui_DockSpaceOverViewport;
pub const dockSpaceOverViewportEx = ImGui_DockSpaceOverViewportEx;
pub const setNextWindowDockID = ImGui_SetNextWindowDockID;
pub const setNextWindowClass = ImGui_SetNextWindowClass;
pub const getWindowDockID = ImGui_GetWindowDockID;
pub const isWindowDocked = ImGui_IsWindowDocked;
pub const logToTTY = ImGui_LogToTTY;
pub const logToFile = ImGui_LogToFile;
pub const logToClipboard = ImGui_LogToClipboard;
pub const logFinish = ImGui_LogFinish;
pub const logButtons = ImGui_LogButtons;
pub const logText = ImGui_LogText;
pub const beginDragDropSource = ImGui_BeginDragDropSource;
pub const setDragDropPayload = ImGui_SetDragDropPayload;
pub const endDragDropSource = ImGui_EndDragDropSource;
pub const beginDragDropTarget = ImGui_BeginDragDropTarget;
pub const acceptDragDropPayload = ImGui_AcceptDragDropPayload;
pub const endDragDropTarget = ImGui_EndDragDropTarget;
pub const getDragDropPayload = ImGui_GetDragDropPayload;
pub const beginDisabled = ImGui_BeginDisabled;
pub const endDisabled = ImGui_EndDisabled;
pub const pushClipRect = ImGui_PushClipRect;
pub const popClipRect = ImGui_PopClipRect;
pub const setItemDefaultFocus = ImGui_SetItemDefaultFocus;
pub const setKeyboardFocusHere = ImGui_SetKeyboardFocusHere;
pub const setKeyboardFocusHereEx = ImGui_SetKeyboardFocusHereEx;
pub const setNavCursorVisible = ImGui_SetNavCursorVisible;
pub const setNextItemAllowOverlap = ImGui_SetNextItemAllowOverlap;
pub const isItemHovered = ImGui_IsItemHovered;
pub const isItemActive = ImGui_IsItemActive;
pub const isItemFocused = ImGui_IsItemFocused;
pub const isItemClicked = ImGui_IsItemClicked;
pub const isItemClickedEx = ImGui_IsItemClickedEx;
pub const isItemVisible = ImGui_IsItemVisible;
pub const isItemEdited = ImGui_IsItemEdited;
pub const isItemActivated = ImGui_IsItemActivated;
pub const isItemDeactivated = ImGui_IsItemDeactivated;
pub const isItemDeactivatedAfterEdit = ImGui_IsItemDeactivatedAfterEdit;
pub const isItemToggledOpen = ImGui_IsItemToggledOpen;
pub const isAnyItemHovered = ImGui_IsAnyItemHovered;
pub const isAnyItemActive = ImGui_IsAnyItemActive;
pub const isAnyItemFocused = ImGui_IsAnyItemFocused;
pub const getItemID = ImGui_GetItemID;
pub const getItemRectMin = ImGui_GetItemRectMin;
pub const getItemRectMax = ImGui_GetItemRectMax;
pub const getItemRectSize = ImGui_GetItemRectSize;
pub const getMainViewport = ImGui_GetMainViewport;
pub const getBackgroundDrawList = ImGui_GetBackgroundDrawList;
pub const getBackgroundDrawListEx = ImGui_GetBackgroundDrawListEx;
pub const getForegroundDrawList = ImGui_GetForegroundDrawList;
pub const getForegroundDrawListEx = ImGui_GetForegroundDrawListEx;
pub const isRectVisibleBySize = ImGui_IsRectVisibleBySize;
pub const isRectVisible = ImGui_IsRectVisible;
pub const getTime = ImGui_GetTime;
pub const getFrameCount = ImGui_GetFrameCount;
pub const getDrawListSharedData = ImGui_GetDrawListSharedData;
pub const getStyleColorName = ImGui_GetStyleColorName;
pub const setStateStorage = ImGui_SetStateStorage;
pub const getStateStorage = ImGui_GetStateStorage;
pub const calcTextSize = ImGui_CalcTextSize;
pub const calcTextSizeEx = ImGui_CalcTextSizeEx;
pub const colorConvertU32ToFloat4 = ImGui_ColorConvertU32ToFloat4;
pub const colorConvertFloat4ToU32 = ImGui_ColorConvertFloat4ToU32;
pub const colorConvertRGBtoHSV = ImGui_ColorConvertRGBtoHSV;
pub const colorConvertHSVtoRGB = ImGui_ColorConvertHSVtoRGB;
pub const isKeyDown = ImGui_IsKeyDown;
pub const isKeyPressed = ImGui_IsKeyPressed;
pub const isKeyPressedEx = ImGui_IsKeyPressedEx;
pub const isKeyReleased = ImGui_IsKeyReleased;
pub const isKeyChordPressed = ImGui_IsKeyChordPressed;
pub const getKeyPressedAmount = ImGui_GetKeyPressedAmount;
pub const getKeyName = ImGui_GetKeyName;
pub const setNextFrameWantCaptureKeyboard = ImGui_SetNextFrameWantCaptureKeyboard;
pub const shortcut = ImGui_Shortcut;
pub const setNextItemShortcut = ImGui_SetNextItemShortcut;
pub const setItemKeyOwner = ImGui_SetItemKeyOwner;
pub const isMouseDown = ImGui_IsMouseDown;
pub const isMouseClicked = ImGui_IsMouseClicked;
pub const isMouseClickedEx = ImGui_IsMouseClickedEx;
pub const isMouseReleased = ImGui_IsMouseReleased;
pub const isMouseDoubleClicked = ImGui_IsMouseDoubleClicked;
pub const isMouseReleasedWithDelay = ImGui_IsMouseReleasedWithDelay;
pub const getMouseClickedCount = ImGui_GetMouseClickedCount;
pub const isMouseHoveringRect = ImGui_IsMouseHoveringRect;
pub const isMouseHoveringRectEx = ImGui_IsMouseHoveringRectEx;
pub const isMousePosValid = ImGui_IsMousePosValid;
pub const isAnyMouseDown = ImGui_IsAnyMouseDown;
pub const getMousePos = ImGui_GetMousePos;
pub const getMousePosOnOpeningCurrentPopup = ImGui_GetMousePosOnOpeningCurrentPopup;
pub const isMouseDragging = ImGui_IsMouseDragging;
pub const getMouseDragDelta = ImGui_GetMouseDragDelta;
pub const resetMouseDragDelta = ImGui_ResetMouseDragDelta;
pub const resetMouseDragDeltaEx = ImGui_ResetMouseDragDeltaEx;
pub const getMouseCursor = ImGui_GetMouseCursor;
pub const setMouseCursor = ImGui_SetMouseCursor;
pub const setNextFrameWantCaptureMouse = ImGui_SetNextFrameWantCaptureMouse;
pub const getClipboardText = ImGui_GetClipboardText;
pub const setClipboardText = ImGui_SetClipboardText;
pub const loadIniSettingsFromDisk = ImGui_LoadIniSettingsFromDisk;
pub const loadIniSettingsFromMemory = ImGui_LoadIniSettingsFromMemory;
pub const saveIniSettingsToDisk = ImGui_SaveIniSettingsToDisk;
pub const saveIniSettingsToMemory = ImGui_SaveIniSettingsToMemory;
pub const debugTextEncoding = ImGui_DebugTextEncoding;
pub const debugFlashStyleColor = ImGui_DebugFlashStyleColor;
pub const debugStartItemPicker = ImGui_DebugStartItemPicker;
pub const debugCheckVersionAndDataLayout = ImGui_DebugCheckVersionAndDataLayout;
pub const debugLog = ImGui_DebugLog;
pub const setAllocatorFunctions = ImGui_SetAllocatorFunctions;
pub const getAllocatorFunctions = ImGui_GetAllocatorFunctions;
pub const memAlloc = ImGui_MemAlloc;
pub const memFree = ImGui_MemFree;
pub const updatePlatformWindows = ImGui_UpdatePlatformWindows;
pub const renderPlatformWindowsDefault = ImGui_RenderPlatformWindowsDefault;
pub const renderPlatformWindowsDefaultEx = ImGui_RenderPlatformWindowsDefaultEx;
pub const destroyPlatformWindows = ImGui_DestroyPlatformWindows;
pub const findViewportByID = ImGui_FindViewportByID;
pub const findViewportByPlatformHandle = ImGui_FindViewportByPlatformHandle;
pub const vectorConstruct = ImVector_Construct;
pub const vectorDestruct = ImVector_Destruct;
pub const platformIOSetPlatformGetWindowWorkAreaInsets = ImGuiPlatformIO_SetPlatform_GetWindowWorkAreaInsets;
pub const platformIOSetPlatformGetWindowFramebufferScale = ImGuiPlatformIO_SetPlatform_GetWindowFramebufferScale;
pub const platformIOSetPlatformGetWindowPos = ImGuiPlatformIO_SetPlatform_GetWindowPos;
pub const platformIOSetPlatformGetWindowSize = ImGuiPlatformIO_SetPlatform_GetWindowSize;
pub const WindowFlags = packed struct(c_int) {
    no_title_bar: bool = false,
    no_resize: bool = false,
    no_move: bool = false,
    no_scrollbar: bool = false,
    no_scroll_with_mouse: bool = false,
    no_collapse: bool = false,
    always_auto_resize: bool = false,
    no_background: bool = false,
    no_saved_settings: bool = false,
    no_mouse_inputs: bool = false,
    menu_bar: bool = false,
    horizontal_scrollbar: bool = false,
    no_focus_on_appearing: bool = false,
    no_bring_to_front_on_focus: bool = false,
    always_vertical_scrollbar: bool = false,
    always_horizontal_scrollbar: bool = false,
    no_nav_inputs: bool = false,
    no_nav_focus: bool = false,
    unsaved_document: bool = false,
    no_docking: bool = false,
    __padding0: u12 = 0,
};
pub const ChildFlags = packed struct(c_int) {
    borders: bool = false,
    always_use_window_padding: bool = false,
    resize_x: bool = false,
    resize_y: bool = false,
    auto_resize_x: bool = false,
    auto_resize_y: bool = false,
    always_auto_resize: bool = false,
    frame_style: bool = false,
    nav_flattened: bool = false,
    __padding0: u23 = 0,
};
pub const ItemFlags = packed struct(c_int) {
    no_tab_stop: bool = false,
    no_nav: bool = false,
    no_nav_default_focus: bool = false,
    button_repeat: bool = false,
    auto_close_popups: bool = false,
    allow_duplicate_id: bool = false,
    __padding0: u26 = 0,
};
pub const InputTextFlags = packed struct(c_int) {
    chars_decimal: bool = false,
    chars_hexadecimal: bool = false,
    chars_scientific: bool = false,
    chars_uppercase: bool = false,
    chars_no_blank: bool = false,
    allow_tab_input: bool = false,
    enter_returns_true: bool = false,
    escape_clears_all: bool = false,
    ctrl_enter_for_new_line: bool = false,
    read_only: bool = false,
    password: bool = false,
    always_overwrite: bool = false,
    auto_select_all: bool = false,
    parse_empty_ref_val: bool = false,
    display_empty_ref_val: bool = false,
    no_horizontal_scroll: bool = false,
    no_undo_redo: bool = false,
    elide_left: bool = false,
    callback_completion: bool = false,
    callback_history: bool = false,
    callback_always: bool = false,
    callback_char_filter: bool = false,
    callback_resize: bool = false,
    callback_edit: bool = false,
    word_wrap: bool = false,
    __padding0: u7 = 0,
};
pub const TreeNodeFlags = packed struct(c_int) {
    selected: bool = false,
    framed: bool = false,
    allow_overlap: bool = false,
    no_tree_push_on_open: bool = false,
    no_auto_open_on_log: bool = false,
    default_open: bool = false,
    open_on_double_click: bool = false,
    open_on_arrow: bool = false,
    leaf: bool = false,
    bullet: bool = false,
    frame_padding: bool = false,
    span_avail_width: bool = false,
    span_full_width: bool = false,
    span_label_width: bool = false,
    span_all_columns: bool = false,
    label_span_all_columns: bool = false,
    __padding0: u1 = 0,
    nav_left_jumps_to_parent: bool = false,
    draw_lines_none: bool = false,
    draw_lines_full: bool = false,
    draw_lines_to_nodes: bool = false,
    __padding1: u11 = 0,
};
pub const PopupFlags = packed struct(c_int) {
    mouse_button_right: bool = false,
    mouse_button_middle: bool = false,
    __padding0: u3 = 0,
    no_reopen: bool = false,
    __padding1: u1 = 0,
    no_open_over_existing_popup: bool = false,
    no_open_over_items: bool = false,
    __padding2: u1 = 0,
    any_popup_id: bool = false,
    any_popup_level: bool = false,
    __padding3: u20 = 0,
};
pub const SelectableFlags = packed struct(c_int) {
    no_auto_close_popups: bool = false,
    span_all_columns: bool = false,
    allow_double_click: bool = false,
    disabled: bool = false,
    allow_overlap: bool = false,
    highlight: bool = false,
    select_on_nav: bool = false,
    __padding0: u25 = 0,
};
pub const ComboFlags = packed struct(c_int) {
    popup_align_left: bool = false,
    height_small: bool = false,
    height_regular: bool = false,
    height_large: bool = false,
    height_largest: bool = false,
    no_arrow_button: bool = false,
    no_preview: bool = false,
    width_fit_preview: bool = false,
    __padding0: u24 = 0,
};
pub const TabBarFlags = packed struct(c_int) {
    reorderable: bool = false,
    auto_select_new_tabs: bool = false,
    tab_list_popup_button: bool = false,
    no_close_with_middle_mouse_button: bool = false,
    no_tab_list_scrolling_buttons: bool = false,
    no_tooltip: bool = false,
    draw_selected_overline: bool = false,
    fitting_policy_mixed: bool = false,
    fitting_policy_shrink: bool = false,
    fitting_policy_scroll: bool = false,
    __padding0: u22 = 0,
};
pub const TabItemFlags = packed struct(c_int) {
    unsaved_document: bool = false,
    set_selected: bool = false,
    no_close_with_middle_mouse_button: bool = false,
    no_push_id: bool = false,
    no_tooltip: bool = false,
    no_reorder: bool = false,
    leading: bool = false,
    trailing: bool = false,
    no_assumed_closure: bool = false,
    __padding0: u23 = 0,
};
pub const FocusedFlags = packed struct(c_int) {
    child_windows: bool = false,
    root_window: bool = false,
    any_window: bool = false,
    no_popup_hierarchy: bool = false,
    dock_hierarchy: bool = false,
    __padding0: u27 = 0,
};
pub const HoveredFlags = packed struct(c_int) {
    child_windows: bool = false,
    root_window: bool = false,
    any_window: bool = false,
    no_popup_hierarchy: bool = false,
    dock_hierarchy: bool = false,
    allow_when_blocked_by_popup: bool = false,
    __padding0: u1 = 0,
    allow_when_blocked_by_active_item: bool = false,
    allow_when_overlapped_by_item: bool = false,
    allow_when_overlapped_by_window: bool = false,
    allow_when_disabled: bool = false,
    no_nav_override: bool = false,
    for_tooltip: bool = false,
    stationary: bool = false,
    delay_none: bool = false,
    delay_short: bool = false,
    delay_normal: bool = false,
    no_shared_delay: bool = false,
    __padding1: u14 = 0,
};
pub const DockNodeFlags = packed struct(c_int) {
    keep_alive_only: bool = false,
    __padding0: u1 = 0,
    no_docking_over_central_node: bool = false,
    passthru_central_node: bool = false,
    no_docking_split: bool = false,
    no_resize: bool = false,
    auto_hide_tab_bar: bool = false,
    no_undocking: bool = false,
    __padding1: u24 = 0,
};
pub const DragDropFlags = packed struct(c_int) {
    source_no_preview_tooltip: bool = false,
    source_no_disable_hover: bool = false,
    source_no_hold_to_open_others: bool = false,
    source_allow_null_id: bool = false,
    source_extern: bool = false,
    payload_auto_expire: bool = false,
    payload_no_cross_context: bool = false,
    payload_no_cross_process: bool = false,
    __padding0: u2 = 0,
    accept_before_delivery: bool = false,
    accept_no_draw_default_rect: bool = false,
    accept_no_preview_tooltip: bool = false,
    accept_draw_as_hovered: bool = false,
    __padding1: u18 = 0,
};
pub const DataType = enum(c_int) {
    s8 = 0,
    u8 = 1,
    s16 = 2,
    u16 = 3,
    s32 = 4,
    u32 = 5,
    s64 = 6,
    u64 = 7,
    float = 8,
    double = 9,
    bool = 10,
    string = 11,
    const count = 12;
};
pub const Dir = enum(c_int) {
    none = -1,
    left = 0,
    right = 1,
    up = 2,
    down = 3,
    const count = 4;
};
pub const SortDirection = enum(u8) {
    none = 0,
    ascending = 1,
    descending = 2,
};
pub const Key = enum(c_int) {
    none = 0,
    named_key_begin = 512,
    left_arrow = 513,
    right_arrow = 514,
    up_arrow = 515,
    down_arrow = 516,
    page_up = 517,
    page_down = 518,
    home = 519,
    end = 520,
    insert = 521,
    delete = 522,
    backspace = 523,
    space = 524,
    enter = 525,
    escape = 526,
    left_ctrl = 527,
    left_shift = 528,
    left_alt = 529,
    left_super = 530,
    right_ctrl = 531,
    right_shift = 532,
    right_alt = 533,
    right_super = 534,
    menu = 535,
    @"0" = 536,
    @"1" = 537,
    @"2" = 538,
    @"3" = 539,
    @"4" = 540,
    @"5" = 541,
    @"6" = 542,
    @"7" = 543,
    @"8" = 544,
    @"9" = 545,
    a = 546,
    b = 547,
    c = 548,
    d = 549,
    e = 550,
    f = 551,
    g = 552,
    h = 553,
    i = 554,
    j = 555,
    k = 556,
    l = 557,
    m = 558,
    n = 559,
    o = 560,
    p = 561,
    q = 562,
    r = 563,
    s = 564,
    t = 565,
    u = 566,
    v = 567,
    w = 568,
    x = 569,
    y = 570,
    z = 571,
    f1 = 572,
    f2 = 573,
    f3 = 574,
    f4 = 575,
    f5 = 576,
    f6 = 577,
    f7 = 578,
    f8 = 579,
    f9 = 580,
    f10 = 581,
    f11 = 582,
    f12 = 583,
    f13 = 584,
    f14 = 585,
    f15 = 586,
    f16 = 587,
    f17 = 588,
    f18 = 589,
    f19 = 590,
    f20 = 591,
    f21 = 592,
    f22 = 593,
    f23 = 594,
    f24 = 595,
    apostrophe = 596,
    comma = 597,
    minus = 598,
    period = 599,
    slash = 600,
    semicolon = 601,
    equal = 602,
    left_bracket = 603,
    backslash = 604,
    right_bracket = 605,
    grave_accent = 606,
    caps_lock = 607,
    scroll_lock = 608,
    num_lock = 609,
    print_screen = 610,
    pause = 611,
    keypad0 = 612,
    keypad1 = 613,
    keypad2 = 614,
    keypad3 = 615,
    keypad4 = 616,
    keypad5 = 617,
    keypad6 = 618,
    keypad7 = 619,
    keypad8 = 620,
    keypad9 = 621,
    keypad_decimal = 622,
    keypad_divide = 623,
    keypad_multiply = 624,
    keypad_subtract = 625,
    keypad_add = 626,
    keypad_enter = 627,
    keypad_equal = 628,
    app_back = 629,
    app_forward = 630,
    oem102 = 631,
    gamepad_start = 632,
    gamepad_back = 633,
    gamepad_face_left = 634,
    gamepad_face_right = 635,
    gamepad_face_up = 636,
    gamepad_face_down = 637,
    gamepad_dpad_left = 638,
    gamepad_dpad_right = 639,
    gamepad_dpad_up = 640,
    gamepad_dpad_down = 641,
    gamepad_l1 = 642,
    gamepad_r1 = 643,
    gamepad_l2 = 644,
    gamepad_r2 = 645,
    gamepad_l3 = 646,
    gamepad_r3 = 647,
    gamepad_l_stick_left = 648,
    gamepad_l_stick_right = 649,
    gamepad_l_stick_up = 650,
    gamepad_l_stick_down = 651,
    gamepad_r_stick_left = 652,
    gamepad_r_stick_right = 653,
    gamepad_r_stick_up = 654,
    gamepad_r_stick_down = 655,
    mouse_left = 656,
    mouse_right = 657,
    mouse_middle = 658,
    mouse_x1 = 659,
    mouse_x2 = 660,
    mouse_wheel_x = 661,
    mouse_wheel_y = 662,
    mod_ctrl = 4096,
    mod_shift = 8192,
    mod_alt = 16384,
    mod_super = 32768,
    anon1 = 1,
    anon2 = 2,
    anon3 = 3,
    anon4 = 4,
    anon5 = 5,
    anon6 = 6,
    anon7 = 7,
    anon8 = 8,
    anon9 = 9,
    anon10 = 10,
    anon11 = 11,
    anon12 = 12,
    anon13 = 13,
    anon14 = 14,
    anon15 = 15,
    anon16 = 16,
    anon17 = 17,
    anon18 = 18,
    anon19 = 19,
    anon20 = 20,
    anon21 = 21,
    anon22 = 22,
    anon23 = 23,
    anon24 = 24,
    anon25 = 25,
    anon26 = 26,
    anon27 = 27,
    anon28 = 28,
    anon29 = 29,
    anon30 = 30,
    anon31 = 31,
    anon32 = 32,
    anon33 = 33,
    anon34 = 34,
    anon35 = 35,
    anon36 = 36,
    anon37 = 37,
    anon38 = 38,
    anon39 = 39,
    anon40 = 40,
    anon41 = 41,
    anon42 = 42,
    anon43 = 43,
    anon44 = 44,
    anon45 = 45,
    anon46 = 46,
    anon47 = 47,
    anon48 = 48,
    anon49 = 49,
    anon50 = 50,
    anon51 = 51,
    anon52 = 52,
    anon53 = 53,
    anon54 = 54,
    anon55 = 55,
    anon56 = 56,
    anon57 = 57,
    anon58 = 58,
    anon59 = 59,
    anon60 = 60,
    anon61 = 61,
    anon62 = 62,
    anon63 = 63,
    anon64 = 64,
    anon65 = 65,
    anon66 = 66,
    anon67 = 67,
    anon68 = 68,
    anon69 = 69,
    anon70 = 70,
    anon71 = 71,
    anon72 = 72,
    anon73 = 73,
    anon74 = 74,
    anon75 = 75,
    anon76 = 76,
    anon77 = 77,
    anon78 = 78,
    anon79 = 79,
    anon80 = 80,
    anon81 = 81,
    anon82 = 82,
    anon83 = 83,
    anon84 = 84,
    anon85 = 85,
    anon86 = 86,
    anon87 = 87,
    anon88 = 88,
    anon89 = 89,
    anon90 = 90,
    anon91 = 91,
    anon92 = 92,
    anon93 = 93,
    anon94 = 94,
    anon95 = 95,
    anon96 = 96,
    anon97 = 97,
    anon98 = 98,
    anon99 = 99,
    anon100 = 100,
    anon101 = 101,
    anon102 = 102,
    anon103 = 103,
    anon104 = 104,
    anon105 = 105,
    anon106 = 106,
    anon107 = 107,
    anon108 = 108,
    anon109 = 109,
    anon110 = 110,
    anon111 = 111,
    anon112 = 112,
    anon113 = 113,
    anon114 = 114,
    anon115 = 115,
    anon116 = 116,
    anon117 = 117,
    anon118 = 118,
    anon119 = 119,
    anon120 = 120,
    anon121 = 121,
    anon122 = 122,
    anon123 = 123,
    anon124 = 124,
    anon125 = 125,
    anon126 = 126,
    anon127 = 127,
    anon128 = 128,
    anon129 = 129,
    anon130 = 130,
    anon131 = 131,
    anon132 = 132,
    anon133 = 133,
    anon134 = 134,
    anon135 = 135,
    anon136 = 136,
    anon137 = 137,
    anon138 = 138,
    anon139 = 139,
    anon140 = 140,
    anon141 = 141,
    anon142 = 142,
    anon143 = 143,
    anon144 = 144,
    anon145 = 145,
    anon146 = 146,
    anon147 = 147,
    anon148 = 148,
    anon149 = 149,
    anon150 = 150,
    anon151 = 151,
    anon152 = 152,
    anon153 = 153,
    anon154 = 154,
    const named_key_count = 155;
    const count = 667;
};
pub const InputFlags = packed struct(c_int) {
    repeat: bool = false,
    __padding0: u9 = 0,
    route_active: bool = false,
    route_focused: bool = false,
    route_global: bool = false,
    route_always: bool = false,
    route_over_focused: bool = false,
    route_over_active: bool = false,
    route_unless_bg_focused: bool = false,
    route_from_root_window: bool = false,
    tooltip: bool = false,
    __padding1: u13 = 0,
};
pub const ConfigFlags = packed struct(c_int) {
    nav_enable_keyboard: bool = false,
    nav_enable_gamepad: bool = false,
    __padding0: u2 = 0,
    no_mouse: bool = false,
    no_mouse_cursor_change: bool = false,
    no_keyboard: bool = false,
    docking_enable: bool = false,
    __padding1: u2 = 0,
    viewports_enable: bool = false,
    __padding2: u9 = 0,
    is_srgb: bool = false,
    is_touch_screen: bool = false,
    __padding3: u10 = 0,
};
pub const BackendFlags = packed struct(c_int) {
    has_gamepad: bool = false,
    has_mouse_cursors: bool = false,
    has_set_mouse_pos: bool = false,
    renderer_has_vtx_offset: bool = false,
    renderer_has_textures: bool = false,
    __padding0: u5 = 0,
    renderer_has_viewports: bool = false,
    platform_has_viewports: bool = false,
    has_mouse_hovered_viewport: bool = false,
    has_parent_viewport: bool = false,
    __padding1: u18 = 0,
};
pub const Col = enum(c_int) {
    text = 0,
    text_disabled = 1,
    window_bg = 2,
    child_bg = 3,
    popup_bg = 4,
    border = 5,
    border_shadow = 6,
    frame_bg = 7,
    frame_bg_hovered = 8,
    frame_bg_active = 9,
    title_bg = 10,
    title_bg_active = 11,
    title_bg_collapsed = 12,
    menu_bar_bg = 13,
    scrollbar_bg = 14,
    scrollbar_grab = 15,
    scrollbar_grab_hovered = 16,
    scrollbar_grab_active = 17,
    check_mark = 18,
    slider_grab = 19,
    slider_grab_active = 20,
    button = 21,
    button_hovered = 22,
    button_active = 23,
    header = 24,
    header_hovered = 25,
    header_active = 26,
    separator = 27,
    separator_hovered = 28,
    separator_active = 29,
    resize_grip = 30,
    resize_grip_hovered = 31,
    resize_grip_active = 32,
    input_text_cursor = 33,
    tab_hovered = 34,
    tab = 35,
    tab_selected = 36,
    tab_selected_overline = 37,
    tab_dimmed = 38,
    tab_dimmed_selected = 39,
    tab_dimmed_selected_overline = 40,
    docking_preview = 41,
    docking_empty_bg = 42,
    plot_lines = 43,
    plot_lines_hovered = 44,
    plot_histogram = 45,
    plot_histogram_hovered = 46,
    table_header_bg = 47,
    table_border_strong = 48,
    table_border_light = 49,
    table_row_bg = 50,
    table_row_bg_alt = 51,
    text_link = 52,
    text_selected_bg = 53,
    tree_lines = 54,
    drag_drop_target = 55,
    drag_drop_target_bg = 56,
    unsaved_marker = 57,
    nav_cursor = 58,
    nav_windowing_highlight = 59,
    nav_windowing_dim_bg = 60,
    modal_window_dim_bg = 61,
    const count = 62;
};
pub const StyleVar = enum(c_int) {
    alpha = 0,
    disabled_alpha = 1,
    window_padding = 2,
    window_rounding = 3,
    window_border_size = 4,
    window_min_size = 5,
    window_title_align = 6,
    child_rounding = 7,
    child_border_size = 8,
    popup_rounding = 9,
    popup_border_size = 10,
    frame_padding = 11,
    frame_rounding = 12,
    frame_border_size = 13,
    item_spacing = 14,
    item_inner_spacing = 15,
    indent_spacing = 16,
    cell_padding = 17,
    scrollbar_size = 18,
    scrollbar_rounding = 19,
    scrollbar_padding = 20,
    grab_min_size = 21,
    grab_rounding = 22,
    image_border_size = 23,
    tab_rounding = 24,
    tab_border_size = 25,
    tab_min_width_base = 26,
    tab_min_width_shrink = 27,
    tab_bar_border_size = 28,
    tab_bar_overline_size = 29,
    table_angled_headers_angle = 30,
    table_angled_headers_text_align = 31,
    tree_lines_size = 32,
    tree_lines_rounding = 33,
    button_text_align = 34,
    selectable_text_align = 35,
    separator_text_border_size = 36,
    separator_text_align = 37,
    separator_text_padding = 38,
    docking_separator_size = 39,
    const count = 40;
};
pub const ButtonFlags = packed struct(c_int) {
    mouse_button_left: bool = false,
    mouse_button_right: bool = false,
    mouse_button_middle: bool = false,
    enable_nav: bool = false,
    __padding0: u28 = 0,
};
pub const ColorEditFlags = packed struct(c_int) {
    __padding0: u1 = 0,
    no_alpha: bool = false,
    no_picker: bool = false,
    no_options: bool = false,
    no_small_preview: bool = false,
    no_inputs: bool = false,
    no_tooltip: bool = false,
    no_label: bool = false,
    no_side_preview: bool = false,
    no_drag_drop: bool = false,
    no_border: bool = false,
    alpha_opaque: bool = false,
    alpha_no_bg: bool = false,
    alpha_preview_half: bool = false,
    __padding1: u2 = 0,
    alpha_bar: bool = false,
    __padding2: u2 = 0,
    hdr: bool = false,
    display_rgb: bool = false,
    display_hsv: bool = false,
    display_hex: bool = false,
    uint8: bool = false,
    float: bool = false,
    picker_hue_bar: bool = false,
    picker_hue_wheel: bool = false,
    input_rgb: bool = false,
    input_hsv: bool = false,
    __padding3: u3 = 0,
};
pub const SliderFlags = packed struct(c_int) {
    __padding0: u5 = 0,
    logarithmic: bool = false,
    no_round_to_format: bool = false,
    no_input: bool = false,
    wrap_around: bool = false,
    clamp_on_input: bool = false,
    clamp_zero_range: bool = false,
    no_speed_tweaks: bool = false,
    __padding1: u20 = 0,
};
pub const MouseButton = enum(c_int) {
    left = 0,
    right = 1,
    middle = 2,
    anon3 = 3,
    anon4 = 4,
    const count = 5;
};
pub const MouseCursor = enum(c_int) {
    none = -1,
    arrow = 0,
    text_input = 1,
    resize_all = 2,
    resize_ns = 3,
    resize_ew = 4,
    resize_nesw = 5,
    resize_nwse = 6,
    hand = 7,
    wait = 8,
    progress = 9,
    not_allowed = 10,
    const count = 11;
};
pub const MouseSource = enum(c_int) {
    mouse = 0,
    touch_screen = 1,
    pen = 2,
    const count = 3;
};
pub const Cond = enum(c_int) {
    none = 0,
    always = 1,
    once = 2,
    first_use_ever = 4,
    appearing = 8,
};
pub const TableFlags = packed struct(c_int) {
    resizable: bool = false,
    reorderable: bool = false,
    hideable: bool = false,
    sortable: bool = false,
    no_saved_settings: bool = false,
    context_menu_in_body: bool = false,
    row_bg: bool = false,
    borders_inner_h: bool = false,
    borders_outer_h: bool = false,
    borders_inner_v: bool = false,
    borders_outer_v: bool = false,
    no_borders_in_body: bool = false,
    no_borders_in_body_until_resize: bool = false,
    sizing_fixed_fit: bool = false,
    sizing_fixed_same: bool = false,
    sizing_stretch_same: bool = false,
    no_host_extend_x: bool = false,
    no_host_extend_y: bool = false,
    no_keep_columns_visible: bool = false,
    precise_widths: bool = false,
    no_clip: bool = false,
    pad_outer_x: bool = false,
    no_pad_outer_x: bool = false,
    no_pad_inner_x: bool = false,
    scroll_x: bool = false,
    scroll_y: bool = false,
    sort_multi: bool = false,
    sort_tristate: bool = false,
    highlight_hovered_column: bool = false,
    __padding0: u3 = 0,
};
pub const TableColumnFlags = packed struct(c_int) {
    disabled: bool = false,
    default_hide: bool = false,
    default_sort: bool = false,
    width_stretch: bool = false,
    width_fixed: bool = false,
    no_resize: bool = false,
    no_reorder: bool = false,
    no_hide: bool = false,
    no_clip: bool = false,
    no_sort: bool = false,
    no_sort_ascending: bool = false,
    no_sort_descending: bool = false,
    no_header_label: bool = false,
    no_header_width: bool = false,
    prefer_sort_ascending: bool = false,
    prefer_sort_descending: bool = false,
    indent_enable: bool = false,
    indent_disable: bool = false,
    angled_header: bool = false,
    __padding0: u5 = 0,
    is_enabled: bool = false,
    is_visible: bool = false,
    is_sorted: bool = false,
    is_hovered: bool = false,
    __padding1: u4 = 0,
};
pub const TableRowFlags = packed struct(c_int) {
    headers: bool = false,
    __padding0: u31 = 0,
};
pub const TableBgTarget = enum(c_int) {
    none = 0,
    row_bg0 = 1,
    row_bg1 = 2,
    cell_bg = 3,
};
pub const ListClipperFlags = packed struct(c_int) {
    no_set_table_row_counters: bool = false,
    __padding0: u31 = 0,
};
pub const MultiSelectFlags = packed struct(c_int) {
    single_select: bool = false,
    no_select_all: bool = false,
    no_range_select: bool = false,
    no_auto_select: bool = false,
    no_auto_clear: bool = false,
    no_auto_clear_on_reselect: bool = false,
    box_select1d: bool = false,
    box_select2d: bool = false,
    box_select_no_scroll: bool = false,
    clear_on_escape: bool = false,
    clear_on_click_void: bool = false,
    scope_window: bool = false,
    scope_rect: bool = false,
    select_on_click: bool = false,
    select_on_click_release: bool = false,
    __padding0: u1 = 0,
    nav_wrap_x: bool = false,
    no_select_on_right_click: bool = false,
    __padding1: u14 = 0,
};
pub const SelectionRequestType = enum(c_int) {
    none = 0,
    set_all = 1,
    set_range = 2,
};
pub const DrawFlags = packed struct(c_int) {
    closed: bool = false,
    __padding0: u3 = 0,
    round_corners_top_left: bool = false,
    round_corners_top_right: bool = false,
    round_corners_bottom_left: bool = false,
    round_corners_bottom_right: bool = false,
    round_corners_none: bool = false,
    __padding1: u23 = 0,
};
pub const DrawListFlags = packed struct(c_int) {
    anti_aliased_lines: bool = false,
    anti_aliased_lines_use_tex: bool = false,
    anti_aliased_fill: bool = false,
    allow_vtx_offset: bool = false,
    __padding0: u28 = 0,
};
pub const TextureFormat = enum(c_int) {
    rgba32 = 0,
    alpha8 = 1,
};
pub const TextureStatus = enum(c_int) {
    ok = 0,
    destroyed = 1,
    want_create = 2,
    want_updates = 3,
    want_destroy = 4,
};
pub const FontAtlasFlags = packed struct(c_int) {
    no_power_of_two_height: bool = false,
    no_mouse_cursors: bool = false,
    no_baked_lines: bool = false,
    __padding0: u29 = 0,
};
pub const FontFlags = packed struct(c_int) {
    __padding0: u1 = 0,
    no_load_error: bool = false,
    no_load_glyphs: bool = false,
    lock_baked_sizes: bool = false,
    __padding1: u28 = 0,
};
pub const ViewportFlags = packed struct(c_int) {
    is_platform_window: bool = false,
    is_platform_monitor: bool = false,
    owned_by_app: bool = false,
    no_decoration: bool = false,
    no_task_bar_icon: bool = false,
    no_focus_on_appearing: bool = false,
    no_focus_on_click: bool = false,
    no_inputs: bool = false,
    no_renderer_clear: bool = false,
    no_auto_merge: bool = false,
    top_most: bool = false,
    can_host_other_windows: bool = false,
    is_minimized: bool = false,
    is_focused: bool = false,
    __padding0: u18 = 0,
};
pub const DrawListSharedData = opaque {};
pub const FontAtlasBuilder = opaque {};
pub const FontLoader = opaque {};
pub const Context = opaque {};
pub const Vec2 = extern struct {
    x: f32,
    y: f32,
};
pub const Vec4 = extern struct {
    x: f32,
    y: f32,
    z: f32,
    w: f32,
};
pub const TextureRef = extern struct {
    _tex_data: [*c]TextureData,
    _tex_id: TextureID,
    pub const getTexID = ImTextureRef_GetTexID;
};
pub const TableSortSpecs = extern struct {
    specs: [*c]const TableColumnSortSpecs,
    specs_count: c_int,
    specs_dirty: bool,
};
pub const TableColumnSortSpecs = extern struct {
    column_user_id: ID,
    column_index: S16,
    sort_order: S16,
    sort_direction: SortDirection,
};
pub const VectorImGuiTextRange = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]TextFilterImGuiTextRange,
};
pub const Vectorchar = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]u8,
};
pub const VectorImGuiStoragePair = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]StoragePair,
};
pub const VectorImGuiSelectionRequest = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]SelectionRequest,
};
pub const VectorImDrawChannel = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]DrawChannel,
};
pub const VectorImDrawCmd = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]DrawCmd,
};
pub const VectorImDrawIdx = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]DrawIdx,
};
pub const VectorImDrawVert = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]DrawVert,
};
pub const VectorImVec2 = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]Vec2,
};
pub const VectorImVec4 = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]Vec4,
};
pub const VectorImTextureRef = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]TextureRef,
};
pub const VectorImU8 = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]U8,
};
pub const VectorImDrawListPtr = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c][*c]DrawList,
};
pub const VectorImTextureRect = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]TextureRect,
};
pub const VectorImU32 = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]U32,
};
pub const VectorImWchar = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]Wchar,
};
pub const VectorImFontPtr = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c][*c]Font,
};
pub const VectorImFontConfig = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]FontConfig,
};
pub const VectorImDrawListSharedDataPtr = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]?*DrawListSharedData,
};
pub const Vectorfloat = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]f32,
};
pub const VectorImU16 = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]U16,
};
pub const VectorImFontGlyph = extern struct {
    size: c_int,
    capacity: c_int,
    data: ?*FontGlyph,
};
pub const VectorImFontConfigPtr = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c][*c]FontConfig,
};
pub const VectorImGuiPlatformMonitor = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]PlatformMonitor,
};
pub const VectorImTextureDataPtr = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c][*c]TextureData,
};
pub const VectorImGuiViewportPtr = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c][*c]Viewport,
};
pub const Style = extern struct {
    font_size_base: f32,
    font_scale_main: f32,
    font_scale_dpi: f32,
    alpha: f32,
    disabled_alpha: f32,
    window_padding: Vec2,
    window_rounding: f32,
    window_border_size: f32,
    window_border_hover_padding: f32,
    window_min_size: Vec2,
    window_title_align: Vec2,
    window_menu_button_position: Dir,
    child_rounding: f32,
    child_border_size: f32,
    popup_rounding: f32,
    popup_border_size: f32,
    frame_padding: Vec2,
    frame_rounding: f32,
    frame_border_size: f32,
    item_spacing: Vec2,
    item_inner_spacing: Vec2,
    cell_padding: Vec2,
    touch_extra_padding: Vec2,
    indent_spacing: f32,
    columns_min_spacing: f32,
    scrollbar_size: f32,
    scrollbar_rounding: f32,
    scrollbar_padding: f32,
    grab_min_size: f32,
    grab_rounding: f32,
    log_slider_deadzone: f32,
    image_border_size: f32,
    tab_rounding: f32,
    tab_border_size: f32,
    tab_min_width_base: f32,
    tab_min_width_shrink: f32,
    tab_close_button_min_width_selected: f32,
    tab_close_button_min_width_unselected: f32,
    tab_bar_border_size: f32,
    tab_bar_overline_size: f32,
    table_angled_headers_angle: f32,
    table_angled_headers_text_align: Vec2,
    tree_lines_flags: TreeNodeFlags,
    tree_lines_size: f32,
    tree_lines_rounding: f32,
    drag_drop_target_rounding: f32,
    drag_drop_target_border_size: f32,
    drag_drop_target_padding: f32,
    color_button_position: Dir,
    button_text_align: Vec2,
    selectable_text_align: Vec2,
    separator_text_border_size: f32,
    separator_text_align: Vec2,
    separator_text_padding: Vec2,
    display_window_padding: Vec2,
    display_safe_area_padding: Vec2,
    docking_node_has_close_button: bool,
    docking_separator_size: f32,
    mouse_cursor_scale: f32,
    anti_aliased_lines: bool,
    anti_aliased_lines_use_tex: bool,
    anti_aliased_fill: bool,
    curve_tessellation_tol: f32,
    circle_tessellation_max_error: f32,
    colors: [toUsize(Col.count)]Vec4,
    hover_stationary_delay: f32,
    hover_delay_short: f32,
    hover_delay_normal: f32,
    hover_flags_for_tooltip_mouse: HoveredFlags,
    hover_flags_for_tooltip_nav: HoveredFlags,
    _main_scale: f32,
    _next_frame_font_size_base: f32,
    pub const scaleAllSizes = ImGuiStyle_ScaleAllSizes;
};
pub const KeyData = extern struct {
    down: bool,
    down_duration: f32,
    down_duration_prev: f32,
    analog_value: f32,
};
pub const IO = extern struct {
    config_flags: ConfigFlags,
    backend_flags: BackendFlags,
    display_size: Vec2,
    display_framebuffer_scale: Vec2,
    delta_time: f32,
    ini_saving_rate: f32,
    ini_filename: [*c]const u8,
    log_filename: [*c]const u8,
    user_data: ?*anyopaque,
    fonts: [*c]FontAtlas,
    font_default: [*c]Font,
    font_allow_user_scaling: bool,
    config_nav_swap_gamepad_buttons: bool,
    config_nav_move_set_mouse_pos: bool,
    config_nav_capture_keyboard: bool,
    config_nav_escape_clear_focus_item: bool,
    config_nav_escape_clear_focus_window: bool,
    config_nav_cursor_visible_auto: bool,
    config_nav_cursor_visible_always: bool,
    config_docking_no_split: bool,
    config_docking_no_docking_over: bool,
    config_docking_with_shift: bool,
    config_docking_always_tab_bar: bool,
    config_docking_transparent_payload: bool,
    config_viewports_no_auto_merge: bool,
    config_viewports_no_task_bar_icon: bool,
    config_viewports_no_decoration: bool,
    config_viewports_no_default_parent: bool,
    config_viewports_platform_focus_sets_im_gui_focus: bool,
    config_dpi_scale_fonts: bool,
    config_dpi_scale_viewports: bool,
    mouse_draw_cursor: bool,
    config_mac_osx_behaviors: bool,
    config_input_trickle_event_queue: bool,
    config_input_text_cursor_blink: bool,
    config_input_text_enter_keep_active: bool,
    config_drag_click_to_input_text: bool,
    config_windows_resize_from_edges: bool,
    config_windows_move_from_title_bar_only: bool,
    config_windows_copy_contents_with_ctrl_c: bool,
    config_scrollbar_scroll_by_page: bool,
    config_memory_compact_timer: f32,
    mouse_double_click_time: f32,
    mouse_double_click_max_dist: f32,
    mouse_drag_threshold: f32,
    key_repeat_delay: f32,
    key_repeat_rate: f32,
    config_error_recovery: bool,
    config_error_recovery_enable_assert: bool,
    config_error_recovery_enable_debug_log: bool,
    config_error_recovery_enable_tooltip: bool,
    config_debug_is_debugger_present: bool,
    config_debug_highlight_id_conflicts: bool,
    config_debug_highlight_id_conflicts_show_item_picker: bool,
    config_debug_begin_return_value_once: bool,
    config_debug_begin_return_value_loop: bool,
    config_debug_ignore_focus_loss: bool,
    config_debug_ini_settings: bool,
    backend_platform_name: [*c]const u8,
    backend_renderer_name: [*c]const u8,
    backend_platform_user_data: ?*anyopaque,
    backend_renderer_user_data: ?*anyopaque,
    backend_language_user_data: ?*anyopaque,
    want_capture_mouse: bool,
    want_capture_keyboard: bool,
    want_text_input: bool,
    want_set_mouse_pos: bool,
    want_save_ini_settings: bool,
    nav_active: bool,
    nav_visible: bool,
    framerate: f32,
    metrics_render_vertices: c_int,
    metrics_render_indices: c_int,
    metrics_render_windows: c_int,
    metrics_active_windows: c_int,
    mouse_delta: Vec2,
    ctx: ?*Context,
    mouse_pos: Vec2,
    mouse_down: [5]bool,
    mouse_wheel: f32,
    mouse_wheel_h: f32,
    mouse_source: MouseSource,
    mouse_hovered_viewport: ID,
    key_ctrl: bool,
    key_shift: bool,
    key_alt: bool,
    key_super: bool,
    key_mods: KeyChord,
    keys_data: [toUsize(Key.named_key_count)]KeyData,
    want_capture_mouse_unless_popup_close: bool,
    mouse_pos_prev: Vec2,
    mouse_clicked_pos: [5]Vec2,
    mouse_clicked_time: [5]f64,
    mouse_clicked: [5]bool,
    mouse_double_clicked: [5]bool,
    mouse_clicked_count: [5]U16,
    mouse_clicked_last_count: [5]U16,
    mouse_released: [5]bool,
    mouse_released_time: [5]f64,
    mouse_down_owned: [5]bool,
    mouse_down_owned_unless_popup_close: [5]bool,
    mouse_wheel_request_axis_swap: bool,
    mouse_ctrl_left_as_right_click: bool,
    mouse_down_duration: [5]f32,
    mouse_down_duration_prev: [5]f32,
    mouse_drag_max_distance_abs: [5]Vec2,
    mouse_drag_max_distance_sqr: [5]f32,
    pen_pressure: f32,
    app_focus_lost: bool,
    app_accepting_events: bool,
    input_queue_surrogate: Wchar16,
    input_queue_characters: VectorImWchar,
    pub const addKeyEvent = ImGuiIO_AddKeyEvent;
    pub const addKeyAnalogEvent = ImGuiIO_AddKeyAnalogEvent;
    pub const addMousePosEvent = ImGuiIO_AddMousePosEvent;
    pub const addMouseButtonEvent = ImGuiIO_AddMouseButtonEvent;
    pub const addMouseWheelEvent = ImGuiIO_AddMouseWheelEvent;
    pub const addMouseSourceEvent = ImGuiIO_AddMouseSourceEvent;
    pub const addMouseViewportEvent = ImGuiIO_AddMouseViewportEvent;
    pub const addFocusEvent = ImGuiIO_AddFocusEvent;
    pub const addInputCharacter = ImGuiIO_AddInputCharacter;
    pub const addInputCharacterUTF16 = ImGuiIO_AddInputCharacterUTF16;
    pub const addInputCharactersUTF8 = ImGuiIO_AddInputCharactersUTF8;
    pub const setKeyEventNativeData = ImGuiIO_SetKeyEventNativeData;
    pub const setKeyEventNativeDataEx = ImGuiIO_SetKeyEventNativeDataEx;
    pub const setAppAcceptingEvents = ImGuiIO_SetAppAcceptingEvents;
    pub const clearEventsQueue = ImGuiIO_ClearEventsQueue;
    pub const clearInputKeys = ImGuiIO_ClearInputKeys;
    pub const clearInputMouse = ImGuiIO_ClearInputMouse;
};
pub const InputTextCallbackData = extern struct {
    ctx: ?*Context,
    event_flag: InputTextFlags,
    flags: InputTextFlags,
    user_data: ?*anyopaque,
    event_char: Wchar,
    event_key: Key,
    buf: [*c]u8,
    buf_text_len: c_int,
    buf_size: c_int,
    buf_dirty: bool,
    cursor_pos: c_int,
    selection_start: c_int,
    selection_end: c_int,
    pub const deleteChars = ImGuiInputTextCallbackData_DeleteChars;
    pub const insertChars = ImGuiInputTextCallbackData_InsertChars;
    pub const selectAll = ImGuiInputTextCallbackData_SelectAll;
    pub const clearSelection = ImGuiInputTextCallbackData_ClearSelection;
    pub const hasSelection = ImGuiInputTextCallbackData_HasSelection;
};
pub const SizeCallbackData = extern struct {
    user_data: ?*anyopaque,
    pos: Vec2,
    current_size: Vec2,
    desired_size: Vec2,
};
pub const WindowClass = extern struct {
    class_id: ID,
    parent_viewport_id: ID,
    focus_route_parent_window_id: ID,
    viewport_flags_override_set: ViewportFlags,
    viewport_flags_override_clear: ViewportFlags,
    tab_item_flags_override_set: TabItemFlags,
    dock_node_flags_override_set: DockNodeFlags,
    docking_always_tab_bar: bool,
    docking_allow_unclassed: bool,
};
pub const Payload = extern struct {
    data: ?*anyopaque,
    data_size: c_int,
    source_id: ID,
    source_parent_id: ID,
    data_frame_count: c_int,
    data_type: [32 + 1]u8,
    preview: bool,
    delivery: bool,
    pub const clear = ImGuiPayload_Clear;
    pub const isDataType = ImGuiPayload_IsDataType;
    pub const isPreview = ImGuiPayload_IsPreview;
    pub const isDelivery = ImGuiPayload_IsDelivery;
};
pub const TextFilterImGuiTextRange = extern struct {
    b: [*c]const u8,
    e: [*c]const u8,
    pub const empty = ImGuiTextFilter_ImGuiTextRange_empty;
    pub const split = ImGuiTextFilter_ImGuiTextRange_split;
};
pub const TextFilter = extern struct {
    input_buf: [256]u8,
    filters: VectorImGuiTextRange,
    count_grep: c_int,
    pub const draw = ImGuiTextFilter_Draw;
    pub const passFilter = ImGuiTextFilter_PassFilter;
    pub const build = ImGuiTextFilter_Build;
    pub const clear = ImGuiTextFilter_Clear;
    pub const isActive = ImGuiTextFilter_IsActive;
};
pub const TextBuffer = extern struct {
    buf: Vectorchar,
    pub const begin = ImGuiTextBuffer_begin;
    pub const end = ImGuiTextBuffer_end;
    pub const size = ImGuiTextBuffer_size;
    pub const empty = ImGuiTextBuffer_empty;
    pub const clear = ImGuiTextBuffer_clear;
    pub const resize = ImGuiTextBuffer_resize;
    pub const reserve = ImGuiTextBuffer_reserve;
    pub const cStr = ImGuiTextBuffer_c_str;
    pub const append = ImGuiTextBuffer_append;
    pub const appendf = ImGuiTextBuffer_appendf;
};
pub const StoragePair = extern struct {
    key: ID,
    data: anonymoustype0,
};
pub const anonymoustype0 = extern union {
    val_i: c_int,
    val_f: f32,
    val_p: ?*anyopaque,
};
pub const Storage = extern struct {
    data: VectorImGuiStoragePair,
    pub const clear = ImGuiStorage_Clear;
    pub const getInt = ImGuiStorage_GetInt;
    pub const setInt = ImGuiStorage_SetInt;
    pub const getBool = ImGuiStorage_GetBool;
    pub const setBool = ImGuiStorage_SetBool;
    pub const getFloat = ImGuiStorage_GetFloat;
    pub const setFloat = ImGuiStorage_SetFloat;
    pub const getVoidPtr = ImGuiStorage_GetVoidPtr;
    pub const setVoidPtr = ImGuiStorage_SetVoidPtr;
    pub const getIntRef = ImGuiStorage_GetIntRef;
    pub const getBoolRef = ImGuiStorage_GetBoolRef;
    pub const getFloatRef = ImGuiStorage_GetFloatRef;
    pub const getVoidPtrRef = ImGuiStorage_GetVoidPtrRef;
    pub const buildSortByKey = ImGuiStorage_BuildSortByKey;
    pub const setAllInt = ImGuiStorage_SetAllInt;
};
pub const ListClipper = extern struct {
    ctx: ?*Context,
    display_start: c_int,
    display_end: c_int,
    items_count: c_int,
    items_height: f32,
    start_pos_y: f64,
    start_seek_offset_y: f64,
    temp_data: ?*anyopaque,
    flags: ListClipperFlags,
    pub const begin = ImGuiListClipper_Begin;
    pub const end = ImGuiListClipper_End;
    pub const step = ImGuiListClipper_Step;
    pub const includeItemByIndex = ImGuiListClipper_IncludeItemByIndex;
    pub const includeItemsByIndex = ImGuiListClipper_IncludeItemsByIndex;
    pub const seekCursorForItem = ImGuiListClipper_SeekCursorForItem;
};
pub const Color = extern struct {
    value: Vec4,
    pub const setHSV = ImColor_SetHSV;
    pub const hsv = ImColor_HSV;
};
pub const MultiSelectIO = extern struct {
    requests: VectorImGuiSelectionRequest,
    range_src_item: SelectionUserData,
    nav_id_item: SelectionUserData,
    nav_id_selected: bool,
    range_src_reset: bool,
    items_count: c_int,
};
pub const SelectionRequest = extern struct {
    type: SelectionRequestType,
    selected: bool,
    range_direction: S8,
    range_first_item: SelectionUserData,
    range_last_item: SelectionUserData,
};
pub const SelectionBasicStorage = extern struct {
    size: c_int,
    preserve_order: bool,
    user_data: ?*anyopaque,
    adapter_index_to_storage_id: *const fn([*c]SelectionBasicStorage, c_int, ) callconv(.c) ID,
    _selection_order: c_int,
    _storage: Storage,
    pub const applyRequests = ImGuiSelectionBasicStorage_ApplyRequests;
    pub const contains = ImGuiSelectionBasicStorage_Contains;
    pub const clear = ImGuiSelectionBasicStorage_Clear;
    pub const swap = ImGuiSelectionBasicStorage_Swap;
    pub const setItemSelected = ImGuiSelectionBasicStorage_SetItemSelected;
    pub const getNextSelectedItem = ImGuiSelectionBasicStorage_GetNextSelectedItem;
    pub const getStorageIdFromIndex = ImGuiSelectionBasicStorage_GetStorageIdFromIndex;
};
pub const SelectionExternalStorage = extern struct {
    user_data: ?*anyopaque,
    adapter_set_item_selected: *const fn([*c]SelectionExternalStorage, c_int, bool, ) callconv(.c) void,
    pub const applyRequests = ImGuiSelectionExternalStorage_ApplyRequests;
};
pub const DrawCmd = extern struct {
    clip_rect: Vec4,
    tex_ref: TextureRef,
    vtx_offset: c_uint,
    idx_offset: c_uint,
    elem_count: c_uint,
    user_callback: DrawCallback,
    user_callback_data: ?*anyopaque,
    user_callback_data_size: c_int,
    user_callback_data_offset: c_int,
    pub const getTexID = ImDrawCmd_GetTexID;
};
pub const DrawVert = extern struct {
    pos: Vec2,
    uv: Vec2,
    col: U32,
};
pub const DrawCmdHeader = extern struct {
    clip_rect: Vec4,
    tex_ref: TextureRef,
    vtx_offset: c_uint,
};
pub const DrawChannel = extern struct {
    _cmd_buffer: VectorImDrawCmd,
    _idx_buffer: VectorImDrawIdx,
};
pub const DrawListSplitter = extern struct {
    _current: c_int,
    _count: c_int,
    _channels: VectorImDrawChannel,
    pub const clear = ImDrawListSplitter_Clear;
    pub const clearFreeMemory = ImDrawListSplitter_ClearFreeMemory;
    pub const split = ImDrawListSplitter_Split;
    pub const merge = ImDrawListSplitter_Merge;
    pub const setCurrentChannel = ImDrawListSplitter_SetCurrentChannel;
};
pub const DrawList = extern struct {
    cmd_buffer: VectorImDrawCmd,
    idx_buffer: VectorImDrawIdx,
    vtx_buffer: VectorImDrawVert,
    flags: DrawListFlags,
    _vtx_current_idx: c_uint,
    _data: ?*DrawListSharedData,
    _vtx_write_ptr: [*c]DrawVert,
    _idx_write_ptr: [*c]DrawIdx,
    _path: VectorImVec2,
    _cmd_header: DrawCmdHeader,
    _splitter: DrawListSplitter,
    _clip_rect_stack: VectorImVec4,
    _texture_stack: VectorImTextureRef,
    _callbacks_data_buf: VectorImU8,
    _fringe_scale: f32,
    _owner_name: [*c]const u8,
    pub const pushClipRect = ImDrawList_PushClipRect;
    pub const pushClipRectFullScreen = ImDrawList_PushClipRectFullScreen;
    pub const popClipRect = ImDrawList_PopClipRect;
    pub const pushTexture = ImDrawList_PushTexture;
    pub const popTexture = ImDrawList_PopTexture;
    pub const getClipRectMin = ImDrawList_GetClipRectMin;
    pub const getClipRectMax = ImDrawList_GetClipRectMax;
    pub const addLine = ImDrawList_AddLine;
    pub const addLineEx = ImDrawList_AddLineEx;
    pub const addRect = ImDrawList_AddRect;
    pub const addRectEx = ImDrawList_AddRectEx;
    pub const addRectFilled = ImDrawList_AddRectFilled;
    pub const addRectFilledEx = ImDrawList_AddRectFilledEx;
    pub const addRectFilledMultiColor = ImDrawList_AddRectFilledMultiColor;
    pub const addQuad = ImDrawList_AddQuad;
    pub const addQuadEx = ImDrawList_AddQuadEx;
    pub const addQuadFilled = ImDrawList_AddQuadFilled;
    pub const addTriangle = ImDrawList_AddTriangle;
    pub const addTriangleEx = ImDrawList_AddTriangleEx;
    pub const addTriangleFilled = ImDrawList_AddTriangleFilled;
    pub const addCircle = ImDrawList_AddCircle;
    pub const addCircleEx = ImDrawList_AddCircleEx;
    pub const addCircleFilled = ImDrawList_AddCircleFilled;
    pub const addNgon = ImDrawList_AddNgon;
    pub const addNgonEx = ImDrawList_AddNgonEx;
    pub const addNgonFilled = ImDrawList_AddNgonFilled;
    pub const addEllipse = ImDrawList_AddEllipse;
    pub const addEllipseEx = ImDrawList_AddEllipseEx;
    pub const addEllipseFilled = ImDrawList_AddEllipseFilled;
    pub const addEllipseFilledEx = ImDrawList_AddEllipseFilledEx;
    pub const addText = ImDrawList_AddText;
    pub const addTextEx = ImDrawList_AddTextEx;
    pub const addTextImFontPtr = ImDrawList_AddTextImFontPtr;
    pub const addTextImFontPtrEx = ImDrawList_AddTextImFontPtrEx;
    pub const addBezierCubic = ImDrawList_AddBezierCubic;
    pub const addBezierQuadratic = ImDrawList_AddBezierQuadratic;
    pub const addPolyline = ImDrawList_AddPolyline;
    pub const addConvexPolyFilled = ImDrawList_AddConvexPolyFilled;
    pub const addConcavePolyFilled = ImDrawList_AddConcavePolyFilled;
    pub const addImage = ImDrawList_AddImage;
    pub const addImageEx = ImDrawList_AddImageEx;
    pub const addImageQuad = ImDrawList_AddImageQuad;
    pub const addImageQuadEx = ImDrawList_AddImageQuadEx;
    pub const addImageRounded = ImDrawList_AddImageRounded;
    pub const pathClear = ImDrawList_PathClear;
    pub const pathLineTo = ImDrawList_PathLineTo;
    pub const pathLineToMergeDuplicate = ImDrawList_PathLineToMergeDuplicate;
    pub const pathFillConvex = ImDrawList_PathFillConvex;
    pub const pathFillConcave = ImDrawList_PathFillConcave;
    pub const pathStroke = ImDrawList_PathStroke;
    pub const pathArcTo = ImDrawList_PathArcTo;
    pub const pathArcToFast = ImDrawList_PathArcToFast;
    pub const pathEllipticalArcTo = ImDrawList_PathEllipticalArcTo;
    pub const pathEllipticalArcToEx = ImDrawList_PathEllipticalArcToEx;
    pub const pathBezierCubicCurveTo = ImDrawList_PathBezierCubicCurveTo;
    pub const pathBezierQuadraticCurveTo = ImDrawList_PathBezierQuadraticCurveTo;
    pub const pathRect = ImDrawList_PathRect;
    pub const addCallback = ImDrawList_AddCallback;
    pub const addCallbackEx = ImDrawList_AddCallbackEx;
    pub const addDrawCmd = ImDrawList_AddDrawCmd;
    pub const cloneOutput = ImDrawList_CloneOutput;
    pub const channelsSplit = ImDrawList_ChannelsSplit;
    pub const channelsMerge = ImDrawList_ChannelsMerge;
    pub const channelsSetCurrent = ImDrawList_ChannelsSetCurrent;
    pub const primReserve = ImDrawList_PrimReserve;
    pub const primUnreserve = ImDrawList_PrimUnreserve;
    pub const primRect = ImDrawList_PrimRect;
    pub const primRectUV = ImDrawList_PrimRectUV;
    pub const primQuadUV = ImDrawList_PrimQuadUV;
    pub const primWriteVtx = ImDrawList_PrimWriteVtx;
    pub const primWriteIdx = ImDrawList_PrimWriteIdx;
    pub const primVtx = ImDrawList_PrimVtx;
    pub const setDrawListSharedData = ImDrawList__SetDrawListSharedData;
    pub const resetForNewFrame = ImDrawList__ResetForNewFrame;
    pub const clearFreeMemory = ImDrawList__ClearFreeMemory;
    pub const popUnusedDrawCmd = ImDrawList__PopUnusedDrawCmd;
    pub const tryMergeDrawCmds = ImDrawList__TryMergeDrawCmds;
    pub const onChangedClipRect = ImDrawList__OnChangedClipRect;
    pub const onChangedTexture = ImDrawList__OnChangedTexture;
    pub const onChangedVtxOffset = ImDrawList__OnChangedVtxOffset;
    pub const setTexture = ImDrawList__SetTexture;
    pub const calcCircleAutoSegmentCount = ImDrawList__CalcCircleAutoSegmentCount;
    pub const pathArcToFastEx = ImDrawList__PathArcToFastEx;
    pub const pathArcToN = ImDrawList__PathArcToN;
};
pub const DrawData = extern struct {
    valid: bool,
    cmd_lists_count: c_int,
    total_idx_count: c_int,
    total_vtx_count: c_int,
    cmd_lists: VectorImDrawListPtr,
    display_pos: Vec2,
    display_size: Vec2,
    framebuffer_scale: Vec2,
    owner_viewport: [*c]Viewport,
    textures: [*c]VectorImTextureDataPtr,
    pub const clear = ImDrawData_Clear;
    pub const addDrawList = ImDrawData_AddDrawList;
    pub const deIndexAllBuffers = ImDrawData_DeIndexAllBuffers;
    pub const scaleClipRects = ImDrawData_ScaleClipRects;
};
pub const TextureRect = extern struct {
    x: c_ushort,
    y: c_ushort,
    w: c_ushort,
    h: c_ushort,
};
pub const TextureData = extern struct {
    unique_id: c_int,
    status: TextureStatus,
    backend_user_data: ?*anyopaque,
    tex_id: TextureID,
    format: TextureFormat,
    width: c_int,
    height: c_int,
    bytes_per_pixel: c_int,
    pixels: [*c]u8,
    used_rect: TextureRect,
    update_rect: TextureRect,
    updates: VectorImTextureRect,
    unused_frames: c_int,
    ref_count: c_ushort,
    use_colors: bool,
    want_destroy_next_frame: bool,
    pub const create = ImTextureData_Create;
    pub const destroyPixels = ImTextureData_DestroyPixels;
    pub const getPixels = ImTextureData_GetPixels;
    pub const getPixelsAt = ImTextureData_GetPixelsAt;
    pub const getSizeInBytes = ImTextureData_GetSizeInBytes;
    pub const getPitch = ImTextureData_GetPitch;
    pub const getTexRef = ImTextureData_GetTexRef;
    pub const getTexID = ImTextureData_GetTexID;
    pub const setTexID = ImTextureData_SetTexID;
    pub const setStatus = ImTextureData_SetStatus;
};
pub const FontConfig = extern struct {
    name: [40]u8,
    font_data: ?*anyopaque,
    font_data_size: c_int,
    font_data_owned_by_atlas: bool,
    merge_mode: bool,
    pixel_snap_h: bool,
    pixel_snap_v: bool,
    oversample_h: S8,
    oversample_v: S8,
    ellipsis_char: Wchar,
    size_pixels: f32,
    glyph_ranges: [*c]const Wchar,
    glyph_exclude_ranges: [*c]const Wchar,
    glyph_offset: Vec2,
    glyph_min_advance_x: f32,
    glyph_max_advance_x: f32,
    glyph_extra_advance_x: f32,
    font_no: U32,
    font_loader_flags: c_uint,
    rasterizer_multiply: f32,
    rasterizer_density: f32,
    flags: FontFlags,
    dst_font: [*c]Font,
    font_loader: ?*const FontLoader,
    font_loader_data: ?*anyopaque,
};
pub const FontGlyph = opaque {};
pub const FontGlyphRangesBuilder = extern struct {
    used_chars: VectorImU32,
    pub const clear = ImFontGlyphRangesBuilder_Clear;
    pub const getBit = ImFontGlyphRangesBuilder_GetBit;
    pub const setBit = ImFontGlyphRangesBuilder_SetBit;
    pub const addChar = ImFontGlyphRangesBuilder_AddChar;
    pub const addText = ImFontGlyphRangesBuilder_AddText;
    pub const addRanges = ImFontGlyphRangesBuilder_AddRanges;
    pub const buildRanges = ImFontGlyphRangesBuilder_BuildRanges;
};
pub const FontAtlasRect = extern struct {
    x: c_ushort,
    y: c_ushort,
    w: c_ushort,
    h: c_ushort,
    uv0: Vec2,
    uv1: Vec2,
};
pub const FontAtlas = extern struct {
    flags: FontAtlasFlags,
    tex_desired_format: TextureFormat,
    tex_glyph_padding: c_int,
    tex_min_width: c_int,
    tex_min_height: c_int,
    tex_max_width: c_int,
    tex_max_height: c_int,
    user_data: ?*anyopaque,
    tex_ref: TextureRef,
    tex_data: [*c]TextureData,
    tex_list: VectorImTextureDataPtr,
    locked: bool,
    renderer_has_textures: bool,
    tex_is_built: bool,
    tex_pixels_use_colors: bool,
    tex_uv_scale: Vec2,
    tex_uv_white_pixel: Vec2,
    fonts: VectorImFontPtr,
    sources: VectorImFontConfig,
    tex_uv_lines: [IM_DRAWLIST_TEX_LINES_WIDTH_MAX + 1]Vec4,
    tex_next_unique_id: c_int,
    font_next_unique_id: c_int,
    draw_list_shared_datas: VectorImDrawListSharedDataPtr,
    builder: ?*FontAtlasBuilder,
    font_loader: ?*const FontLoader,
    font_loader_name: [*c]const u8,
    font_loader_data: ?*anyopaque,
    font_loader_flags: c_uint,
    ref_count: c_int,
    owner_context: ?*Context,
    pub const addFont = ImFontAtlas_AddFont;
    pub const addFontDefault = ImFontAtlas_AddFontDefault;
    pub const addFontFromFileTTF = ImFontAtlas_AddFontFromFileTTF;
    pub const addFontFromMemoryTTF = ImFontAtlas_AddFontFromMemoryTTF;
    pub const addFontFromMemoryCompressedTTF = ImFontAtlas_AddFontFromMemoryCompressedTTF;
    pub const addFontFromMemoryCompressedBase85TTF = ImFontAtlas_AddFontFromMemoryCompressedBase85TTF;
    pub const removeFont = ImFontAtlas_RemoveFont;
    pub const clear = ImFontAtlas_Clear;
    pub const compactCache = ImFontAtlas_CompactCache;
    pub const setFontLoader = ImFontAtlas_SetFontLoader;
    pub const clearInputData = ImFontAtlas_ClearInputData;
    pub const clearFonts = ImFontAtlas_ClearFonts;
    pub const clearTexData = ImFontAtlas_ClearTexData;
    pub const getGlyphRangesDefault = ImFontAtlas_GetGlyphRangesDefault;
    pub const addCustomRect = ImFontAtlas_AddCustomRect;
    pub const removeCustomRect = ImFontAtlas_RemoveCustomRect;
    pub const getCustomRect = ImFontAtlas_GetCustomRect;
};
pub const FontBaked = opaque {};
pub const Font = extern struct {
    last_baked: ?*FontBaked,
    owner_atlas: [*c]FontAtlas,
    flags: FontFlags,
    current_rasterizer_density: f32,
    font_id: ID,
    legacy_size: f32,
    sources: VectorImFontConfigPtr,
    ellipsis_char: Wchar,
    fallback_char: Wchar,
    used8k_pages_map: [(IM_UNICODE_CODEPOINT_MAX + 1) / 8192 / 8]U8,
    ellipsis_auto_bake: bool,
    remap_pairs: Storage,
    pub const isGlyphInFont = ImFont_IsGlyphInFont;
    pub const isLoaded = ImFont_IsLoaded;
    pub const getDebugName = ImFont_GetDebugName;
    pub const getFontBaked = ImFont_GetFontBaked;
    pub const getFontBakedEx = ImFont_GetFontBakedEx;
    pub const calcTextSizeA = ImFont_CalcTextSizeA;
    pub const calcTextSizeAEx = ImFont_CalcTextSizeAEx;
    pub const calcWordWrapPosition = ImFont_CalcWordWrapPosition;
    pub const renderChar = ImFont_RenderChar;
    pub const renderCharEx = ImFont_RenderCharEx;
    pub const renderText = ImFont_RenderText;
    pub const clearOutputData = ImFont_ClearOutputData;
    pub const addRemapChar = ImFont_AddRemapChar;
    pub const isGlyphRangeUnused = ImFont_IsGlyphRangeUnused;
};
pub const Viewport = extern struct {
    id: ID,
    flags: ViewportFlags,
    pos: Vec2,
    size: Vec2,
    framebuffer_scale: Vec2,
    work_pos: Vec2,
    work_size: Vec2,
    dpi_scale: f32,
    parent_viewport_id: ID,
    parent_viewport: [*c]Viewport,
    draw_data: [*c]DrawData,
    renderer_user_data: ?*anyopaque,
    platform_user_data: ?*anyopaque,
    platform_handle: ?*anyopaque,
    platform_handle_raw: ?*anyopaque,
    platform_window_created: bool,
    platform_request_move: bool,
    platform_request_resize: bool,
    platform_request_close: bool,
    pub const getCenter = ImGuiViewport_GetCenter;
    pub const getWorkCenter = ImGuiViewport_GetWorkCenter;
};
pub const PlatformIO = extern struct {
    platform_get_clipboard_text_fn: *const fn(?*Context, ) callconv(.c) [*c]const u8,
    platform_set_clipboard_text_fn: *const fn(?*Context, [*c]const u8, ) callconv(.c) void,
    platform_clipboard_user_data: ?*anyopaque,
    platform_open_in_shell_fn: *const fn(?*Context, [*c]const u8, ) callconv(.c) bool,
    platform_open_in_shell_user_data: ?*anyopaque,
    platform_set_ime_data_fn: *const fn(?*Context, [*c]Viewport, [*c]PlatformImeData, ) callconv(.c) void,
    platform_ime_user_data: ?*anyopaque,
    platform_locale_decimal_point: Wchar,
    renderer_texture_max_width: c_int,
    renderer_texture_max_height: c_int,
    renderer_render_state: ?*anyopaque,
    platform_create_window: *const fn([*c]Viewport, ) callconv(.c) void,
    platform_destroy_window: *const fn([*c]Viewport, ) callconv(.c) void,
    platform_show_window: *const fn([*c]Viewport, ) callconv(.c) void,
    platform_set_window_pos: *const fn([*c]Viewport, Vec2, ) callconv(.c) void,
    platform_get_window_pos: *const fn([*c]Viewport, ) callconv(.c) Vec2,
    platform_set_window_size: *const fn([*c]Viewport, Vec2, ) callconv(.c) void,
    platform_get_window_size: *const fn([*c]Viewport, ) callconv(.c) Vec2,
    platform_get_window_framebuffer_scale: *const fn([*c]Viewport, ) callconv(.c) Vec2,
    platform_set_window_focus: *const fn([*c]Viewport, ) callconv(.c) void,
    platform_get_window_focus: *const fn([*c]Viewport, ) callconv(.c) bool,
    platform_get_window_minimized: *const fn([*c]Viewport, ) callconv(.c) bool,
    platform_set_window_title: *const fn([*c]Viewport, [*c]const u8, ) callconv(.c) void,
    platform_set_window_alpha: *const fn([*c]Viewport, f32, ) callconv(.c) void,
    platform_update_window: *const fn([*c]Viewport, ) callconv(.c) void,
    platform_render_window: *const fn([*c]Viewport, ?*anyopaque, ) callconv(.c) void,
    platform_swap_buffers: *const fn([*c]Viewport, ?*anyopaque, ) callconv(.c) void,
    platform_get_window_dpi_scale: *const fn([*c]Viewport, ) callconv(.c) f32,
    platform_on_changed_viewport: *const fn([*c]Viewport, ) callconv(.c) void,
    platform_get_window_work_area_insets: *const fn([*c]Viewport, ) callconv(.c) Vec4,
    platform_create_vk_surface: *const fn([*c]Viewport, U64, ?*const anyopaque, [*c]U64, ) callconv(.c) c_int,
    renderer_create_window: *const fn([*c]Viewport, ) callconv(.c) void,
    renderer_destroy_window: *const fn([*c]Viewport, ) callconv(.c) void,
    renderer_set_window_size: *const fn([*c]Viewport, Vec2, ) callconv(.c) void,
    renderer_render_window: *const fn([*c]Viewport, ?*anyopaque, ) callconv(.c) void,
    renderer_swap_buffers: *const fn([*c]Viewport, ?*anyopaque, ) callconv(.c) void,
    monitors: VectorImGuiPlatformMonitor,
    textures: VectorImTextureDataPtr,
    viewports: VectorImGuiViewportPtr,
    pub const clearPlatformHandlers = ImGuiPlatformIO_ClearPlatformHandlers;
    pub const clearRendererHandlers = ImGuiPlatformIO_ClearRendererHandlers;
};
pub const PlatformMonitor = extern struct {
    main_pos: Vec2,
    main_size: Vec2,
    work_pos: Vec2,
    work_size: Vec2,
    dpi_scale: f32,
    platform_handle: ?*anyopaque,
};
pub const PlatformImeData = extern struct {
    want_visible: bool,
    want_text_input: bool,
    input_pos: Vec2,
    input_line_height: f32,
    viewport_id: ID,
};
fn toUsize(v: anytype) usize {
    if (@typeInfo(@TypeOf(v)) == .@"enum") return @intFromEnum(v);
    return @intCast(v);
}
pub const internal = struct {
pub const TableColumnIdx = S16;
pub const TableDrawChannelIdx = U16;
pub const BitArrayPtr = [*c]U32;
pub const PoolIdx = c_int;
pub const KeyRoutingIndex = S16;
pub const ErrorCallback = *const fn(?*Context, ?*anyopaque, [*c]const u8, ) callconv(.c) void;
pub const ContextHookCallback = *const fn(?*Context, [*c]ContextHook, ) callconv(.c) void;
pub const stbrpnodeim = stbrpnode;
extern fn cImHashData(*const anyopaque, usize, ) callconv(.c) ID;
extern fn cImHashDataEx(*const anyopaque, usize, ID, ) callconv(.c) ID;
extern fn cImHashStr([*c]const u8, ) callconv(.c) ID;
extern fn cImHashStrEx([*c]const u8, usize, ID, ) callconv(.c) ID;
extern fn cImHashSkipUncontributingPrefix([*c]const u8, ) callconv(.c) [*c]const u8;
extern fn cImAlphaBlendColors(U32, U32, ) callconv(.c) U32;
extern fn cImIsPowerOfTwo(c_int, ) callconv(.c) bool;
extern fn cImIsPowerOfTwoImU64(U64, ) callconv(.c) bool;
extern fn cImUpperPowerOfTwo(c_int, ) callconv(.c) c_int;
extern fn cImCountSetBits(c_uint, ) callconv(.c) c_uint;
extern fn cImStricmp([*c]const u8, [*c]const u8, ) callconv(.c) c_int;
extern fn cImStrnicmp([*c]const u8, [*c]const u8, usize, ) callconv(.c) c_int;
extern fn cImStrncpy(*u8, [*c]const u8, usize, ) callconv(.c) void;
extern fn cImStrdup([*c]const u8, ) callconv(.c) ?*u8;
extern fn cImMemdup(*const anyopaque, usize, ) callconv(.c) ?*anyopaque;
extern fn cImStrdupcpy(*u8, *usize, [*c]const u8, ) callconv(.c) ?*u8;
extern fn cImStrchrRange([*c]const u8, [*c]const u8, u8, ) callconv(.c) [*c]const u8;
extern fn cImStreolRange([*c]const u8, [*c]const u8, ) callconv(.c) [*c]const u8;
extern fn cImStristr([*c]const u8, [*c]const u8, [*c]const u8, [*c]const u8, ) callconv(.c) [*c]const u8;
extern fn cImStrTrimBlanks(*u8, ) callconv(.c) void;
extern fn cImStrSkipBlank([*c]const u8, ) callconv(.c) [*c]const u8;
extern fn cImStrlenW(*const Wchar, ) callconv(.c) c_int;
extern fn cImStrbol([*c]const u8, [*c]const u8, ) callconv(.c) [*c]const u8;
extern fn cImToUpper(u8, ) callconv(.c) u8;
extern fn cImCharIsBlankA(u8, ) callconv(.c) bool;
extern fn cImCharIsBlankW(c_uint, ) callconv(.c) bool;
extern fn cImCharIsXdigitA(u8, ) callconv(.c) bool;
extern fn cImFormatString(*u8, usize, [*c]const u8, ..., ) callconv(.c) c_int;
extern fn cImFormatStringToTempBuffer(*[*c]const u8, *[*c]const u8, [*c]const u8, ..., ) callconv(.c) void;
extern fn cImParseFormatFindStart([*c]const u8, ) callconv(.c) [*c]const u8;
extern fn cImParseFormatFindEnd([*c]const u8, ) callconv(.c) [*c]const u8;
extern fn cImParseFormatTrimDecorations([*c]const u8, *u8, usize, ) callconv(.c) [*c]const u8;
extern fn cImParseFormatSanitizeForPrinting([*c]const u8, *u8, usize, ) callconv(.c) void;
extern fn cImParseFormatSanitizeForScanning([*c]const u8, *u8, usize, ) callconv(.c) [*c]const u8;
extern fn cImParseFormatPrecision([*c]const u8, c_int, ) callconv(.c) c_int;
extern fn cImTextCharToUtf8(*[5]u8, c_uint, ) callconv(.c) c_int;
extern fn cImTextStrToUtf8(*u8, c_int, *const Wchar, *const Wchar, ) callconv(.c) c_int;
extern fn cImTextCharFromUtf8(*c_uint, [*c]const u8, [*c]const u8, ) callconv(.c) c_int;
extern fn cImTextStrFromUtf8(*Wchar, c_int, [*c]const u8, [*c]const u8, ) callconv(.c) c_int;
extern fn cImTextStrFromUtf8Ex(*Wchar, c_int, [*c]const u8, [*c]const u8, ?*[*c]const u8, ) callconv(.c) c_int;
extern fn cImTextCountCharsFromUtf8([*c]const u8, [*c]const u8, ) callconv(.c) c_int;
extern fn cImTextCountUtf8BytesFromChar([*c]const u8, [*c]const u8, ) callconv(.c) c_int;
extern fn cImTextCountUtf8BytesFromStr(*const Wchar, *const Wchar, ) callconv(.c) c_int;
extern fn cImTextFindPreviousUtf8Codepoint([*c]const u8, [*c]const u8, ) callconv(.c) [*c]const u8;
extern fn cImTextFindValidUtf8CodepointEnd([*c]const u8, [*c]const u8, [*c]const u8, ) callconv(.c) [*c]const u8;
extern fn cImTextCountLines([*c]const u8, [*c]const u8, ) callconv(.c) c_int;
extern fn cImFontCalcTextSizeEx(*Font, f32, f32, f32, [*c]const u8, [*c]const u8, [*c]const u8, *[*c]const u8, *Vec2, DrawTextFlags, ) callconv(.c) Vec2;
extern fn cImFontCalcWordWrapPositionEx(*Font, f32, [*c]const u8, [*c]const u8, f32, DrawTextFlags, ) callconv(.c) [*c]const u8;
extern fn cImTextCalcWordWrapNextLineStart([*c]const u8, [*c]const u8, DrawTextFlags, ) callconv(.c) [*c]const u8;
extern fn cImFileLoadToMemory([*c]const u8, [*c]const u8, ) callconv(.c) ?*anyopaque;
extern fn cImFileLoadToMemoryEx([*c]const u8, [*c]const u8, ?*usize, c_int, ) callconv(.c) ?*anyopaque;
extern fn cImPow(f32, f32, ) callconv(.c) f32;
extern fn cImPowDouble(f64, f64, ) callconv(.c) f64;
extern fn cImLog(f32, ) callconv(.c) f32;
extern fn cImLogDouble(f64, ) callconv(.c) f64;
extern fn cImAbs(c_int, ) callconv(.c) c_int;
extern fn cImAbsFloat(f32, ) callconv(.c) f32;
extern fn cImAbsDouble(f64, ) callconv(.c) f64;
extern fn cImSign(f32, ) callconv(.c) f32;
extern fn cImSignDouble(f64, ) callconv(.c) f64;
extern fn cImRsqrt(f32, ) callconv(.c) f32;
extern fn cImRsqrtDouble(f64, ) callconv(.c) f64;
extern fn cImMin(Vec2, Vec2, ) callconv(.c) Vec2;
extern fn cImMax(Vec2, Vec2, ) callconv(.c) Vec2;
extern fn cImClamp(Vec2, Vec2, Vec2, ) callconv(.c) Vec2;
extern fn cImLerp(Vec2, Vec2, f32, ) callconv(.c) Vec2;
extern fn cImLerpImVec2(Vec2, Vec2, Vec2, ) callconv(.c) Vec2;
extern fn cImLerpImVec4(Vec4, Vec4, f32, ) callconv(.c) Vec4;
extern fn cImSaturate(f32, ) callconv(.c) f32;
extern fn cImLengthSqr(Vec2, ) callconv(.c) f32;
extern fn cImLengthSqrImVec4(Vec4, ) callconv(.c) f32;
extern fn cImInvLength(Vec2, f32, ) callconv(.c) f32;
extern fn cImTrunc(f32, ) callconv(.c) f32;
extern fn cImTruncImVec2(Vec2, ) callconv(.c) Vec2;
extern fn cImFloor(f32, ) callconv(.c) f32;
extern fn cImFloorImVec2(Vec2, ) callconv(.c) Vec2;
extern fn cImTrunc64(f32, ) callconv(.c) f32;
extern fn cImRound64(f32, ) callconv(.c) f32;
extern fn cImModPositive(c_int, c_int, ) callconv(.c) c_int;
extern fn cImDot(Vec2, Vec2, ) callconv(.c) f32;
extern fn cImRotate(Vec2, f32, f32, ) callconv(.c) Vec2;
extern fn cImLinearSweep(f32, f32, f32, ) callconv(.c) f32;
extern fn cImLinearRemapClamp(f32, f32, f32, f32, f32, ) callconv(.c) f32;
extern fn cImMul(Vec2, Vec2, ) callconv(.c) Vec2;
extern fn cImIsFloatAboveGuaranteedIntegerPrecision(f32, ) callconv(.c) bool;
extern fn cImExponentialMovingAverage(f32, f32, c_int, ) callconv(.c) f32;
extern fn cImBezierCubicCalc(Vec2, Vec2, Vec2, Vec2, f32, ) callconv(.c) Vec2;
extern fn cImBezierCubicClosestPoint(Vec2, Vec2, Vec2, Vec2, Vec2, c_int, ) callconv(.c) Vec2;
extern fn cImBezierCubicClosestPointCasteljau(Vec2, Vec2, Vec2, Vec2, Vec2, f32, ) callconv(.c) Vec2;
extern fn cImBezierQuadraticCalc(Vec2, Vec2, Vec2, f32, ) callconv(.c) Vec2;
extern fn cImLineClosestPoint(Vec2, Vec2, Vec2, ) callconv(.c) Vec2;
extern fn cImTriangleContainsPoint(Vec2, Vec2, Vec2, Vec2, ) callconv(.c) bool;
extern fn cImTriangleClosestPoint(Vec2, Vec2, Vec2, Vec2, ) callconv(.c) Vec2;
extern fn cImTriangleBarycentricCoords(Vec2, Vec2, Vec2, Vec2, *f32, *f32, *f32, ) callconv(.c) void;
extern fn cImTriangleArea(Vec2, Vec2, Vec2, ) callconv(.c) f32;
extern fn cImTriangleIsClockwise(Vec2, Vec2, Vec2, ) callconv(.c) bool;
extern fn ImRect_GetCenter(*const Rect, ) callconv(.c) Vec2;
extern fn ImRect_GetSize(*const Rect, ) callconv(.c) Vec2;
extern fn ImRect_GetWidth(*const Rect, ) callconv(.c) f32;
extern fn ImRect_GetHeight(*const Rect, ) callconv(.c) f32;
extern fn ImRect_GetArea(*const Rect, ) callconv(.c) f32;
extern fn ImRect_GetTL(*const Rect, ) callconv(.c) Vec2;
extern fn ImRect_GetTR(*const Rect, ) callconv(.c) Vec2;
extern fn ImRect_GetBL(*const Rect, ) callconv(.c) Vec2;
extern fn ImRect_GetBR(*const Rect, ) callconv(.c) Vec2;
extern fn ImRect_Contains(*const Rect, Vec2, ) callconv(.c) bool;
extern fn ImRect_ContainsImRect(*const Rect, Rect, ) callconv(.c) bool;
extern fn ImRect_ContainsWithPad(*const Rect, Vec2, Vec2, ) callconv(.c) bool;
extern fn ImRect_Overlaps(*const Rect, Rect, ) callconv(.c) bool;
extern fn ImRect_Add(*Rect, Vec2, ) callconv(.c) void;
extern fn ImRect_AddImRect(*Rect, Rect, ) callconv(.c) void;
extern fn ImRect_Expand(*Rect, f32, ) callconv(.c) void;
extern fn ImRect_ExpandImVec2(*Rect, Vec2, ) callconv(.c) void;
extern fn ImRect_Translate(*Rect, Vec2, ) callconv(.c) void;
extern fn ImRect_TranslateX(*Rect, f32, ) callconv(.c) void;
extern fn ImRect_TranslateY(*Rect, f32, ) callconv(.c) void;
extern fn ImRect_ClipWith(*Rect, Rect, ) callconv(.c) void;
extern fn ImRect_ClipWithFull(*Rect, Rect, ) callconv(.c) void;
extern fn ImRect_Floor(*Rect, ) callconv(.c) void;
extern fn ImRect_IsInverted(*const Rect, ) callconv(.c) bool;
extern fn ImRect_ToVec4(*const Rect, ) callconv(.c) Vec4;
extern fn cImBitArrayGetStorageSizeInBytes(c_int, ) callconv(.c) usize;
extern fn cImBitArrayClearAllBits(*U32, c_int, ) callconv(.c) void;
extern fn cImBitArrayTestBit(*const U32, c_int, ) callconv(.c) bool;
extern fn cImBitArrayClearBit(*U32, c_int, ) callconv(.c) void;
extern fn cImBitArraySetBit(*U32, c_int, ) callconv(.c) void;
extern fn cImBitArraySetBitRange(*U32, c_int, c_int, ) callconv(.c) void;
extern fn ImBitVector_Create(*BitVector, c_int, ) callconv(.c) void;
extern fn ImBitVector_Clear(*BitVector, ) callconv(.c) void;
extern fn ImBitVector_TestBit(*const BitVector, c_int, ) callconv(.c) bool;
extern fn ImBitVector_SetBit(*BitVector, c_int, ) callconv(.c) void;
extern fn ImBitVector_ClearBit(*BitVector, c_int, ) callconv(.c) void;
extern fn ImStableVector_ImFontBaked_32_clear(*StableVectorImFontBaked32, ) callconv(.c) void;
extern fn ImStableVector_ImFontBaked_32_resize(*StableVectorImFontBaked32, c_int, ) callconv(.c) void;
extern fn ImStableVector_ImFontBaked_32_reserve(*StableVectorImFontBaked32, c_int, ) callconv(.c) void;
extern fn ImGuiTextIndex_clear(*TextIndex, ) callconv(.c) void;
extern fn ImGuiTextIndex_size(*TextIndex, ) callconv(.c) c_int;
extern fn ImGuiTextIndex_get_line_begin(*TextIndex, [*c]const u8, c_int, ) callconv(.c) [*c]const u8;
extern fn ImGuiTextIndex_get_line_end(*TextIndex, [*c]const u8, c_int, ) callconv(.c) [*c]const u8;
extern fn ImGuiTextIndex_append(*TextIndex, [*c]const u8, c_int, c_int, ) callconv(.c) void;
extern fn cImLowerBound(*StoragePair, *StoragePair, ID, ) callconv(.c) ?*StoragePair;
extern fn ImDrawListSharedData_SetCircleTessellationMaxError(*DrawListSharedData, f32, ) callconv(.c) void;
extern fn ImGuiStyleVarInfo_GetVarPtr(*const StyleVarInfo, *anyopaque, ) callconv(.c) ?*anyopaque;
extern fn ImGuiMenuColumns_Update(*MenuColumns, f32, bool, ) callconv(.c) void;
extern fn ImGuiMenuColumns_DeclColumns(*MenuColumns, f32, f32, f32, f32, ) callconv(.c) f32;
extern fn ImGuiMenuColumns_CalcNextTotalWidth(*MenuColumns, bool, ) callconv(.c) void;
extern fn ImGuiInputTextDeactivatedState_ClearFreeMemory(*InputTextDeactivatedState, ) callconv(.c) void;
extern fn ImGuiInputTextState_ClearText(*InputTextState, ) callconv(.c) void;
extern fn ImGuiInputTextState_ClearFreeMemory(*InputTextState, ) callconv(.c) void;
extern fn ImGuiInputTextState_OnKeyPressed(*InputTextState, c_int, ) callconv(.c) void;
extern fn ImGuiInputTextState_OnCharPressed(*InputTextState, c_uint, ) callconv(.c) void;
extern fn ImGuiInputTextState_GetPreferredOffsetX(*const InputTextState, ) callconv(.c) f32;
extern fn ImGuiInputTextState_CursorAnimReset(*InputTextState, ) callconv(.c) void;
extern fn ImGuiInputTextState_CursorClamp(*InputTextState, ) callconv(.c) void;
extern fn ImGuiInputTextState_HasSelection(*const InputTextState, ) callconv(.c) bool;
extern fn ImGuiInputTextState_ClearSelection(*InputTextState, ) callconv(.c) void;
extern fn ImGuiInputTextState_GetCursorPos(*const InputTextState, ) callconv(.c) c_int;
extern fn ImGuiInputTextState_GetSelectionStart(*const InputTextState, ) callconv(.c) c_int;
extern fn ImGuiInputTextState_GetSelectionEnd(*const InputTextState, ) callconv(.c) c_int;
extern fn ImGuiInputTextState_SelectAll(*InputTextState, ) callconv(.c) void;
extern fn ImGuiInputTextState_ReloadUserBufAndSelectAll(*InputTextState, ) callconv(.c) void;
extern fn ImGuiInputTextState_ReloadUserBufAndKeepSelection(*InputTextState, ) callconv(.c) void;
extern fn ImGuiInputTextState_ReloadUserBufAndMoveToEnd(*InputTextState, ) callconv(.c) void;
extern fn ImGuiNextWindowData_ClearFlags(*NextWindowData, ) callconv(.c) void;
extern fn ImGuiNextItemData_ClearFlags(*NextItemData, ) callconv(.c) void;
extern fn ImGuiKeyRoutingTable_Clear(*KeyRoutingTable, ) callconv(.c) void;
extern fn ImGuiListClipperRange_FromIndices(c_int, c_int, ) callconv(.c) ListClipperRange;
extern fn ImGuiListClipperRange_FromPositions(f32, f32, c_int, c_int, ) callconv(.c) ListClipperRange;
extern fn ImGuiListClipperData_Reset(*ListClipperData, *ListClipper, ) callconv(.c) void;
extern fn ImGuiNavItemData_Clear(*NavItemData, ) callconv(.c) void;
extern fn ImGuiTypingSelectState_Clear(*TypingSelectState, ) callconv(.c) void;
extern fn ImGuiMultiSelectTempData_Clear(*MultiSelectTempData, ) callconv(.c) void;
extern fn ImGuiMultiSelectTempData_ClearIO(*MultiSelectTempData, ) callconv(.c) void;
extern fn ImGuiDockNode_IsRootNode(*const DockNode, ) callconv(.c) bool;
extern fn ImGuiDockNode_IsDockSpace(*const DockNode, ) callconv(.c) bool;
extern fn ImGuiDockNode_IsFloatingNode(*const DockNode, ) callconv(.c) bool;
extern fn ImGuiDockNode_IsCentralNode(*const DockNode, ) callconv(.c) bool;
extern fn ImGuiDockNode_IsHiddenTabBar(*const DockNode, ) callconv(.c) bool;
extern fn ImGuiDockNode_IsNoTabBar(*const DockNode, ) callconv(.c) bool;
extern fn ImGuiDockNode_IsSplitNode(*const DockNode, ) callconv(.c) bool;
extern fn ImGuiDockNode_IsLeafNode(*const DockNode, ) callconv(.c) bool;
extern fn ImGuiDockNode_IsEmpty(*const DockNode, ) callconv(.c) bool;
extern fn ImGuiDockNode_Rect(*const DockNode, ) callconv(.c) Rect;
extern fn ImGuiDockNode_SetLocalFlags(*DockNode, DockNodeFlags, ) callconv(.c) void;
extern fn ImGuiDockNode_UpdateMergedFlags(*DockNode, ) callconv(.c) void;
extern fn ImGuiViewportP_ClearRequestFlags(*ViewportP, ) callconv(.c) void;
extern fn ImGuiViewportP_CalcWorkRectPos(*const ViewportP, Vec2, ) callconv(.c) Vec2;
extern fn ImGuiViewportP_CalcWorkRectSize(*const ViewportP, Vec2, Vec2, ) callconv(.c) Vec2;
extern fn ImGuiViewportP_UpdateWorkRect(*ViewportP, ) callconv(.c) void;
extern fn ImGuiViewportP_GetMainRect(*const ViewportP, ) callconv(.c) Rect;
extern fn ImGuiViewportP_GetWorkRect(*const ViewportP, ) callconv(.c) Rect;
extern fn ImGuiViewportP_GetBuildWorkRect(*const ViewportP, ) callconv(.c) Rect;
extern fn ImGuiWindowSettings_GetName(*WindowSettings, ) callconv(.c) ?*u8;
extern fn ImGuiWindow_GetIDStr(*Window, [*c]const u8, ) callconv(.c) ID;
extern fn ImGuiWindow_GetIDStrEx(*Window, [*c]const u8, [*c]const u8, ) callconv(.c) ID;
extern fn ImGuiWindow_GetID(*Window, *const anyopaque, ) callconv(.c) ID;
extern fn ImGuiWindow_GetIDInt(*Window, c_int, ) callconv(.c) ID;
extern fn ImGuiWindow_GetIDFromPos(*Window, Vec2, ) callconv(.c) ID;
extern fn ImGuiWindow_GetIDFromRectangle(*Window, Rect, ) callconv(.c) ID;
extern fn ImGuiWindow_Rect(*const Window, ) callconv(.c) Rect;
extern fn ImGuiWindow_TitleBarRect(*const Window, ) callconv(.c) Rect;
extern fn ImGuiWindow_MenuBarRect(*const Window, ) callconv(.c) Rect;
extern fn ImGuiTableSettings_GetColumnSettings(*TableSettings, ) callconv(.c) ?*TableColumnSettings;
extern fn ImGui_GetIOImGuiContextPtr(*Context, ) callconv(.c) ?*IO;
extern fn ImGui_GetPlatformIOImGuiContextPtr(*Context, ) callconv(.c) ?*PlatformIO;
extern fn ImGui_GetCurrentWindowRead() callconv(.c) ?*Window;
extern fn ImGui_GetCurrentWindow() callconv(.c) ?*Window;
extern fn ImGui_FindWindowByID(ID, ) callconv(.c) ?*Window;
extern fn ImGui_FindWindowByName([*c]const u8, ) callconv(.c) ?*Window;
extern fn ImGui_UpdateWindowParentAndRootLinks(*Window, WindowFlags, *Window, ) callconv(.c) void;
extern fn ImGui_UpdateWindowSkipRefresh(*Window, ) callconv(.c) void;
extern fn ImGui_CalcWindowNextAutoFitSize(*Window, ) callconv(.c) Vec2;
extern fn ImGui_IsWindowChildOf(*Window, *Window, bool, bool, ) callconv(.c) bool;
extern fn ImGui_IsWindowInBeginStack(*Window, ) callconv(.c) bool;
extern fn ImGui_IsWindowWithinBeginStackOf(*Window, *Window, ) callconv(.c) bool;
extern fn ImGui_IsWindowAbove(*Window, *Window, ) callconv(.c) bool;
extern fn ImGui_IsWindowNavFocusable(*Window, ) callconv(.c) bool;
extern fn ImGui_SetWindowPosImGuiWindowPtr(*Window, Vec2, Cond, ) callconv(.c) void;
extern fn ImGui_SetWindowSizeImGuiWindowPtr(*Window, Vec2, Cond, ) callconv(.c) void;
extern fn ImGui_SetWindowCollapsedImGuiWindowPtr(*Window, bool, Cond, ) callconv(.c) void;
extern fn ImGui_SetWindowHitTestHole(*Window, Vec2, Vec2, ) callconv(.c) void;
extern fn ImGui_SetWindowHiddenAndSkipItemsForCurrentFrame(*Window, ) callconv(.c) void;
extern fn ImGui_SetWindowParentWindowForFocusRoute(*Window, *Window, ) callconv(.c) void;
extern fn ImGui_WindowRectAbsToRel(*Window, Rect, ) callconv(.c) Rect;
extern fn ImGui_WindowRectRelToAbs(*Window, Rect, ) callconv(.c) Rect;
extern fn ImGui_WindowPosAbsToRel(*Window, Vec2, ) callconv(.c) Vec2;
extern fn ImGui_WindowPosRelToAbs(*Window, Vec2, ) callconv(.c) Vec2;
extern fn ImGui_FocusWindow(*Window, FocusRequestFlags, ) callconv(.c) void;
extern fn ImGui_FocusTopMostWindowUnderOne(*Window, *Window, *Viewport, FocusRequestFlags, ) callconv(.c) void;
extern fn ImGui_BringWindowToFocusFront(*Window, ) callconv(.c) void;
extern fn ImGui_BringWindowToDisplayFront(*Window, ) callconv(.c) void;
extern fn ImGui_BringWindowToDisplayBack(*Window, ) callconv(.c) void;
extern fn ImGui_BringWindowToDisplayBehind(*Window, *Window, ) callconv(.c) void;
extern fn ImGui_FindWindowDisplayIndex(*Window, ) callconv(.c) c_int;
extern fn ImGui_FindBottomMostVisibleWindowWithinBeginStack(*Window, ) callconv(.c) ?*Window;
extern fn ImGui_SetNextWindowRefreshPolicy(WindowRefreshFlags, ) callconv(.c) void;
extern fn ImGui_RegisterUserTexture(*TextureData, ) callconv(.c) void;
extern fn ImGui_UnregisterUserTexture(*TextureData, ) callconv(.c) void;
extern fn ImGui_RegisterFontAtlas(*FontAtlas, ) callconv(.c) void;
extern fn ImGui_UnregisterFontAtlas(*FontAtlas, ) callconv(.c) void;
extern fn ImGui_SetCurrentFont(*Font, f32, f32, ) callconv(.c) void;
extern fn ImGui_UpdateCurrentFontSize(f32, ) callconv(.c) void;
extern fn ImGui_SetFontRasterizerDensity(f32, ) callconv(.c) void;
extern fn ImGui_GetFontRasterizerDensity() callconv(.c) f32;
extern fn ImGui_GetRoundedFontSize(f32, ) callconv(.c) f32;
extern fn ImGui_GetDefaultFont() callconv(.c) ?*Font;
extern fn ImGui_PushPasswordFont() callconv(.c) void;
extern fn ImGui_PopPasswordFont() callconv(.c) void;
extern fn ImGui_GetForegroundDrawListImGuiWindowPtr(*Window, ) callconv(.c) ?*DrawList;
extern fn ImGui_AddDrawListToDrawDataEx(*DrawData, *VectorImDrawListPtr, *DrawList, ) callconv(.c) void;
extern fn ImGui_Initialize() callconv(.c) void;
extern fn ImGui_Shutdown() callconv(.c) void;
extern fn ImGui_UpdateInputEvents(bool, ) callconv(.c) void;
extern fn ImGui_UpdateHoveredWindowAndCaptureFlags(Vec2, ) callconv(.c) void;
extern fn ImGui_FindHoveredWindowEx(Vec2, bool, *?*Window, *?*Window, ) callconv(.c) void;
extern fn ImGui_StartMouseMovingWindow(*Window, ) callconv(.c) void;
extern fn ImGui_StartMouseMovingWindowOrNode(*Window, *DockNode, bool, ) callconv(.c) void;
extern fn ImGui_StopMouseMovingWindow() callconv(.c) void;
extern fn ImGui_UpdateMouseMovingWindowNewFrame() callconv(.c) void;
extern fn ImGui_UpdateMouseMovingWindowEndFrame() callconv(.c) void;
extern fn ImGui_AddContextHook(*Context, *const ContextHook, ) callconv(.c) ID;
extern fn ImGui_RemoveContextHook(*Context, ID, ) callconv(.c) void;
extern fn ImGui_CallContextHooks(*Context, ContextHookType, ) callconv(.c) void;
extern fn ImGui_TranslateWindowsInViewport(*ViewportP, Vec2, Vec2, Vec2, Vec2, ) callconv(.c) void;
extern fn ImGui_ScaleWindowsInViewport(*ViewportP, f32, ) callconv(.c) void;
extern fn ImGui_DestroyPlatformWindow(*ViewportP, ) callconv(.c) void;
extern fn ImGui_SetWindowViewport(*Window, *ViewportP, ) callconv(.c) void;
extern fn ImGui_SetCurrentViewport(*Window, *ViewportP, ) callconv(.c) void;
extern fn ImGui_GetViewportPlatformMonitor(*Viewport, ) callconv(.c) ?*const PlatformMonitor;
extern fn ImGui_FindHoveredViewportFromPlatformWindowStack(Vec2, ) callconv(.c) ?*ViewportP;
extern fn ImGui_MarkIniSettingsDirty() callconv(.c) void;
extern fn ImGui_MarkIniSettingsDirtyImGuiWindowPtr(*Window, ) callconv(.c) void;
extern fn ImGui_ClearIniSettings() callconv(.c) void;
extern fn ImGui_AddSettingsHandler(*const SettingsHandler, ) callconv(.c) void;
extern fn ImGui_RemoveSettingsHandler([*c]const u8, ) callconv(.c) void;
extern fn ImGui_FindSettingsHandler([*c]const u8, ) callconv(.c) ?*SettingsHandler;
extern fn ImGui_CreateNewWindowSettings([*c]const u8, ) callconv(.c) ?*WindowSettings;
extern fn ImGui_FindWindowSettingsByID(ID, ) callconv(.c) ?*WindowSettings;
extern fn ImGui_FindWindowSettingsByWindow(*Window, ) callconv(.c) ?*WindowSettings;
extern fn ImGui_ClearWindowSettings([*c]const u8, ) callconv(.c) void;
extern fn ImGui_LocalizeRegisterEntries(*const LocEntry, c_int, ) callconv(.c) void;
extern fn ImGui_LocalizeGetMsg(LocKey, ) callconv(.c) [*c]const u8;
extern fn ImGui_SetScrollXImGuiWindowPtr(*Window, f32, ) callconv(.c) void;
extern fn ImGui_SetScrollYImGuiWindowPtr(*Window, f32, ) callconv(.c) void;
extern fn ImGui_SetScrollFromPosXImGuiWindowPtr(*Window, f32, f32, ) callconv(.c) void;
extern fn ImGui_SetScrollFromPosYImGuiWindowPtr(*Window, f32, f32, ) callconv(.c) void;
extern fn ImGui_ScrollToItem(ScrollFlags, ) callconv(.c) void;
extern fn ImGui_ScrollToRect(*Window, Rect, ScrollFlags, ) callconv(.c) void;
extern fn ImGui_ScrollToRectEx(*Window, Rect, ScrollFlags, ) callconv(.c) Vec2;
extern fn ImGui_ScrollToBringRectIntoView(*Window, Rect, ) callconv(.c) void;
extern fn ImGui_GetItemStatusFlags() callconv(.c) ItemStatusFlags;
extern fn ImGui_GetItemFlags() callconv(.c) ItemFlags;
extern fn ImGui_GetActiveID() callconv(.c) ID;
extern fn ImGui_GetFocusID() callconv(.c) ID;
extern fn ImGui_SetActiveID(ID, *Window, ) callconv(.c) void;
extern fn ImGui_SetFocusID(ID, *Window, ) callconv(.c) void;
extern fn ImGui_ClearActiveID() callconv(.c) void;
extern fn ImGui_GetHoveredID() callconv(.c) ID;
extern fn ImGui_SetHoveredID(ID, ) callconv(.c) void;
extern fn ImGui_KeepAliveID(ID, ) callconv(.c) void;
extern fn ImGui_MarkItemEdited(ID, ) callconv(.c) void;
extern fn ImGui_PushOverrideID(ID, ) callconv(.c) void;
extern fn ImGui_GetIDWithSeedStr([*c]const u8, [*c]const u8, ID, ) callconv(.c) ID;
extern fn ImGui_GetIDWithSeed(c_int, ID, ) callconv(.c) ID;
extern fn ImGui_ItemSize(Vec2, ) callconv(.c) void;
extern fn ImGui_ItemSizeEx(Vec2, f32, ) callconv(.c) void;
extern fn ImGui_ItemSizeImRect(Rect, ) callconv(.c) void;
extern fn ImGui_ItemSizeImRectEx(Rect, f32, ) callconv(.c) void;
extern fn ImGui_ItemAdd(Rect, ID, ) callconv(.c) bool;
extern fn ImGui_ItemAddEx(Rect, ID, ?*const Rect, ItemFlags, ) callconv(.c) bool;
extern fn ImGui_ItemHoverable(Rect, ID, ItemFlags, ) callconv(.c) bool;
extern fn ImGui_IsWindowContentHoverable(*Window, HoveredFlags, ) callconv(.c) bool;
extern fn ImGui_IsClippedEx(Rect, ID, ) callconv(.c) bool;
extern fn ImGui_SetLastItemData(ID, ItemFlags, ItemStatusFlags, Rect, ) callconv(.c) void;
extern fn ImGui_CalcItemSize(Vec2, f32, f32, ) callconv(.c) Vec2;
extern fn ImGui_CalcWrapWidthForPos(Vec2, f32, ) callconv(.c) f32;
extern fn ImGui_PushMultiItemsWidths(c_int, f32, ) callconv(.c) void;
extern fn ImGui_ShrinkWidths(*ShrinkWidthItem, c_int, f32, f32, ) callconv(.c) void;
extern fn ImGui_CalcClipRectVisibleItemsY(Rect, Vec2, f32, *c_int, *c_int, ) callconv(.c) void;
extern fn ImGui_GetStyleVarInfo(StyleVar, ) callconv(.c) ?*const StyleVarInfo;
extern fn ImGui_BeginDisabledOverrideReenable() callconv(.c) void;
extern fn ImGui_EndDisabledOverrideReenable() callconv(.c) void;
extern fn ImGui_LogBegin(LogFlags, c_int, ) callconv(.c) void;
extern fn ImGui_LogToBuffer() callconv(.c) void;
extern fn ImGui_LogToBufferEx(c_int, ) callconv(.c) void;
extern fn ImGui_LogRenderedText(*const Vec2, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_LogRenderedTextEx(*const Vec2, [*c]const u8, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_LogSetNextTextDecoration([*c]const u8, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_BeginChildEx([*c]const u8, ID, Vec2, ChildFlags, WindowFlags, ) callconv(.c) bool;
extern fn ImGui_BeginPopupEx(ID, WindowFlags, ) callconv(.c) bool;
extern fn ImGui_BeginPopupMenuEx(ID, [*c]const u8, WindowFlags, ) callconv(.c) bool;
extern fn ImGui_OpenPopupEx(ID, ) callconv(.c) void;
extern fn ImGui_OpenPopupExEx(ID, PopupFlags, ) callconv(.c) void;
extern fn ImGui_ClosePopupToLevel(c_int, bool, ) callconv(.c) void;
extern fn ImGui_ClosePopupsOverWindow(*Window, bool, ) callconv(.c) void;
extern fn ImGui_ClosePopupsExceptModals() callconv(.c) void;
extern fn ImGui_IsPopupOpenID(ID, PopupFlags, ) callconv(.c) bool;
extern fn ImGui_GetPopupAllowedExtentRect(*Window, ) callconv(.c) Rect;
extern fn ImGui_GetTopMostPopupModal() callconv(.c) ?*Window;
extern fn ImGui_GetTopMostAndVisiblePopupModal() callconv(.c) ?*Window;
extern fn ImGui_FindBlockingModal(*Window, ) callconv(.c) ?*Window;
extern fn ImGui_FindBestWindowPosForPopup(*Window, ) callconv(.c) Vec2;
extern fn ImGui_FindBestWindowPosForPopupEx(Vec2, Vec2, *Dir, Rect, Rect, PopupPositionPolicy, ) callconv(.c) Vec2;
extern fn ImGui_BeginTooltipEx(TooltipFlags, WindowFlags, ) callconv(.c) bool;
extern fn ImGui_BeginTooltipHidden() callconv(.c) bool;
extern fn ImGui_BeginViewportSideBar([*c]const u8, *Viewport, Dir, f32, WindowFlags, ) callconv(.c) bool;
extern fn ImGui_BeginMenuWithIcon([*c]const u8, [*c]const u8, ) callconv(.c) bool;
extern fn ImGui_BeginMenuWithIconEx([*c]const u8, [*c]const u8, bool, ) callconv(.c) bool;
extern fn ImGui_MenuItemWithIcon([*c]const u8, [*c]const u8, ) callconv(.c) bool;
extern fn ImGui_MenuItemWithIconEx([*c]const u8, [*c]const u8, [*c]const u8, bool, bool, ) callconv(.c) bool;
extern fn ImGui_BeginComboPopup(ID, Rect, ComboFlags, ) callconv(.c) bool;
extern fn ImGui_BeginComboPreview() callconv(.c) bool;
extern fn ImGui_EndComboPreview() callconv(.c) void;
extern fn ImGui_NavInitWindow(*Window, bool, ) callconv(.c) void;
extern fn ImGui_NavInitRequestApplyResult() callconv(.c) void;
extern fn ImGui_NavMoveRequestButNoResultYet() callconv(.c) bool;
extern fn ImGui_NavMoveRequestSubmit(Dir, Dir, NavMoveFlags, ScrollFlags, ) callconv(.c) void;
extern fn ImGui_NavMoveRequestForward(Dir, Dir, NavMoveFlags, ScrollFlags, ) callconv(.c) void;
extern fn ImGui_NavMoveRequestResolveWithLastItem(*NavItemData, ) callconv(.c) void;
extern fn ImGui_NavMoveRequestResolveWithPastTreeNode(*NavItemData, *const TreeNodeStackData, ) callconv(.c) void;
extern fn ImGui_NavMoveRequestCancel() callconv(.c) void;
extern fn ImGui_NavMoveRequestApplyResult() callconv(.c) void;
extern fn ImGui_NavMoveRequestTryWrapping(*Window, NavMoveFlags, ) callconv(.c) void;
extern fn ImGui_NavHighlightActivated(ID, ) callconv(.c) void;
extern fn ImGui_NavClearPreferredPosForAxis(Axis, ) callconv(.c) void;
extern fn ImGui_SetNavCursorVisibleAfterMove() callconv(.c) void;
extern fn ImGui_NavUpdateCurrentWindowIsScrollPushableX() callconv(.c) void;
extern fn ImGui_SetNavWindow(*Window, ) callconv(.c) void;
extern fn ImGui_SetNavID(ID, NavLayer, ID, Rect, ) callconv(.c) void;
extern fn ImGui_SetNavFocusScope(ID, ) callconv(.c) void;
extern fn ImGui_FocusItem() callconv(.c) void;
extern fn ImGui_ActivateItemByID(ID, ) callconv(.c) void;
extern fn ImGui_IsNamedKey(Key, ) callconv(.c) bool;
extern fn ImGui_IsNamedKeyOrMod(Key, ) callconv(.c) bool;
extern fn ImGui_IsLegacyKey(Key, ) callconv(.c) bool;
extern fn ImGui_IsKeyboardKey(Key, ) callconv(.c) bool;
extern fn ImGui_IsGamepadKey(Key, ) callconv(.c) bool;
extern fn ImGui_IsMouseKey(Key, ) callconv(.c) bool;
extern fn ImGui_IsAliasKey(Key, ) callconv(.c) bool;
extern fn ImGui_IsLRModKey(Key, ) callconv(.c) bool;
extern fn ImGui_FixupKeyChord(KeyChord, ) callconv(.c) KeyChord;
extern fn ImGui_ConvertSingleModFlagToKey(Key, ) callconv(.c) Key;
extern fn ImGui_GetKeyDataImGuiContextPtr(*Context, Key, ) callconv(.c) ?*KeyData;
extern fn ImGui_GetKeyData(Key, ) callconv(.c) ?*KeyData;
extern fn ImGui_GetKeyChordName(KeyChord, ) callconv(.c) [*c]const u8;
extern fn ImGui_MouseButtonToKey(MouseButton, ) callconv(.c) Key;
extern fn ImGui_IsMouseDragPastThreshold(MouseButton, ) callconv(.c) bool;
extern fn ImGui_IsMouseDragPastThresholdEx(MouseButton, f32, ) callconv(.c) bool;
extern fn ImGui_GetKeyMagnitude2d(Key, Key, Key, Key, ) callconv(.c) Vec2;
extern fn ImGui_GetNavTweakPressedAmount(Axis, ) callconv(.c) f32;
extern fn ImGui_CalcTypematicRepeatAmount(f32, f32, f32, f32, ) callconv(.c) c_int;
extern fn ImGui_GetTypematicRepeatRate(InputFlags, *f32, *f32, ) callconv(.c) void;
extern fn ImGui_TeleportMousePos(Vec2, ) callconv(.c) void;
extern fn ImGui_SetActiveIdUsingAllKeyboardKeys() callconv(.c) void;
extern fn ImGui_IsActiveIdUsingNavDir(Dir, ) callconv(.c) bool;
extern fn ImGui_GetKeyOwner(Key, ) callconv(.c) ID;
extern fn ImGui_SetKeyOwner(Key, ID, InputFlags, ) callconv(.c) void;
extern fn ImGui_SetKeyOwnersForKeyChord(KeyChord, ID, InputFlags, ) callconv(.c) void;
extern fn ImGui_SetItemKeyOwnerImGuiInputFlags(Key, InputFlags, ) callconv(.c) void;
extern fn ImGui_TestKeyOwner(Key, ID, ) callconv(.c) bool;
extern fn ImGui_GetKeyOwnerData(*Context, Key, ) callconv(.c) ?*KeyOwnerData;
extern fn ImGui_IsKeyDownID(Key, ID, ) callconv(.c) bool;
extern fn ImGui_IsKeyPressedImGuiInputFlags(Key, InputFlags, ) callconv(.c) bool;
extern fn ImGui_IsKeyPressedImGuiInputFlagsEx(Key, InputFlags, ID, ) callconv(.c) bool;
extern fn ImGui_IsKeyReleasedID(Key, ID, ) callconv(.c) bool;
extern fn ImGui_IsKeyChordPressedImGuiInputFlags(KeyChord, InputFlags, ) callconv(.c) bool;
extern fn ImGui_IsKeyChordPressedImGuiInputFlagsEx(KeyChord, InputFlags, ID, ) callconv(.c) bool;
extern fn ImGui_IsMouseDownID(MouseButton, ID, ) callconv(.c) bool;
extern fn ImGui_IsMouseClickedImGuiInputFlags(MouseButton, InputFlags, ) callconv(.c) bool;
extern fn ImGui_IsMouseClickedImGuiInputFlagsEx(MouseButton, InputFlags, ID, ) callconv(.c) bool;
extern fn ImGui_IsMouseReleasedID(MouseButton, ID, ) callconv(.c) bool;
extern fn ImGui_IsMouseDoubleClickedID(MouseButton, ID, ) callconv(.c) bool;
extern fn ImGui_ShortcutID(KeyChord, InputFlags, ID, ) callconv(.c) bool;
extern fn ImGui_SetShortcutRouting(KeyChord, InputFlags, ID, ) callconv(.c) bool;
extern fn ImGui_TestShortcutRouting(KeyChord, ID, ) callconv(.c) bool;
extern fn ImGui_GetShortcutRoutingData(KeyChord, ) callconv(.c) ?*KeyRoutingData;
extern fn ImGui_DockContextInitialize(*Context, ) callconv(.c) void;
extern fn ImGui_DockContextShutdown(*Context, ) callconv(.c) void;
extern fn ImGui_DockContextClearNodes(*Context, ID, bool, ) callconv(.c) void;
extern fn ImGui_DockContextRebuildNodes(*Context, ) callconv(.c) void;
extern fn ImGui_DockContextNewFrameUpdateUndocking(*Context, ) callconv(.c) void;
extern fn ImGui_DockContextNewFrameUpdateDocking(*Context, ) callconv(.c) void;
extern fn ImGui_DockContextEndFrame(*Context, ) callconv(.c) void;
extern fn ImGui_DockContextGenNodeID(*Context, ) callconv(.c) ID;
extern fn ImGui_DockContextQueueDock(*Context, *Window, *DockNode, *Window, Dir, f32, bool, ) callconv(.c) void;
extern fn ImGui_DockContextQueueUndockWindow(*Context, *Window, ) callconv(.c) void;
extern fn ImGui_DockContextQueueUndockNode(*Context, *DockNode, ) callconv(.c) void;
extern fn ImGui_DockContextProcessUndockWindow(*Context, *Window, ) callconv(.c) void;
extern fn ImGui_DockContextProcessUndockWindowEx(*Context, *Window, bool, ) callconv(.c) void;
extern fn ImGui_DockContextProcessUndockNode(*Context, *DockNode, ) callconv(.c) void;
extern fn ImGui_DockContextCalcDropPosForDocking(*Window, *DockNode, *Window, *DockNode, Dir, bool, *Vec2, ) callconv(.c) bool;
extern fn ImGui_DockContextFindNodeByID(*Context, ID, ) callconv(.c) ?*DockNode;
extern fn ImGui_DockNodeWindowMenuHandler_Default(*Context, *DockNode, *TabBar, ) callconv(.c) void;
extern fn ImGui_DockNodeBeginAmendTabBar(*DockNode, ) callconv(.c) bool;
extern fn ImGui_DockNodeEndAmendTabBar() callconv(.c) void;
extern fn ImGui_DockNodeGetRootNode(*DockNode, ) callconv(.c) ?*DockNode;
extern fn ImGui_DockNodeIsInHierarchyOf(*DockNode, *DockNode, ) callconv(.c) bool;
extern fn ImGui_DockNodeGetDepth(*const DockNode, ) callconv(.c) c_int;
extern fn ImGui_DockNodeGetWindowMenuButtonId(*const DockNode, ) callconv(.c) ID;
extern fn ImGui_GetWindowDockNode() callconv(.c) ?*DockNode;
extern fn ImGui_GetWindowAlwaysWantOwnTabBar(*Window, ) callconv(.c) bool;
extern fn ImGui_BeginDocked(*Window, *bool, ) callconv(.c) void;
extern fn ImGui_BeginDockableDragDropSource(*Window, ) callconv(.c) void;
extern fn ImGui_BeginDockableDragDropTarget(*Window, ) callconv(.c) void;
extern fn ImGui_SetWindowDock(*Window, ID, Cond, ) callconv(.c) void;
extern fn ImGui_DockBuilderDockWindow([*c]const u8, ID, ) callconv(.c) void;
extern fn ImGui_DockBuilderGetNode(ID, ) callconv(.c) ?*DockNode;
extern fn ImGui_DockBuilderGetCentralNode(ID, ) callconv(.c) ?*DockNode;
extern fn ImGui_DockBuilderAddNode() callconv(.c) ID;
extern fn ImGui_DockBuilderAddNodeEx(ID, DockNodeFlags, ) callconv(.c) ID;
extern fn ImGui_DockBuilderRemoveNode(ID, ) callconv(.c) void;
extern fn ImGui_DockBuilderRemoveNodeDockedWindows(ID, ) callconv(.c) void;
extern fn ImGui_DockBuilderRemoveNodeDockedWindowsEx(ID, bool, ) callconv(.c) void;
extern fn ImGui_DockBuilderRemoveNodeChildNodes(ID, ) callconv(.c) void;
extern fn ImGui_DockBuilderSetNodePos(ID, Vec2, ) callconv(.c) void;
extern fn ImGui_DockBuilderSetNodeSize(ID, Vec2, ) callconv(.c) void;
extern fn ImGui_DockBuilderSplitNode(ID, Dir, f32, *ID, *ID, ) callconv(.c) ID;
extern fn ImGui_DockBuilderCopyDockSpace(ID, ID, *VectorconstcharPtr, ) callconv(.c) void;
extern fn ImGui_DockBuilderCopyNode(ID, ID, *VectorImGuiID, ) callconv(.c) void;
extern fn ImGui_DockBuilderCopyWindowSettings([*c]const u8, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_DockBuilderFinish(ID, ) callconv(.c) void;
extern fn ImGui_PushFocusScope(ID, ) callconv(.c) void;
extern fn ImGui_PopFocusScope() callconv(.c) void;
extern fn ImGui_GetCurrentFocusScope() callconv(.c) ID;
extern fn ImGui_IsDragDropActive() callconv(.c) bool;
extern fn ImGui_BeginDragDropTargetCustom(Rect, ID, ) callconv(.c) bool;
extern fn ImGui_BeginDragDropTargetViewport(*Viewport, ) callconv(.c) bool;
extern fn ImGui_BeginDragDropTargetViewportEx(*Viewport, ?*const Rect, ) callconv(.c) bool;
extern fn ImGui_ClearDragDrop() callconv(.c) void;
extern fn ImGui_IsDragDropPayloadBeingAccepted() callconv(.c) bool;
extern fn ImGui_RenderDragDropTargetRectForItem(Rect, ) callconv(.c) void;
extern fn ImGui_RenderDragDropTargetRectEx(*DrawList, Rect, ) callconv(.c) void;
extern fn ImGui_GetTypingSelectRequest() callconv(.c) ?*TypingSelectRequest;
extern fn ImGui_GetTypingSelectRequestEx(TypingSelectFlags, ) callconv(.c) ?*TypingSelectRequest;
extern fn ImGui_TypingSelectFindMatch(*TypingSelectRequest, c_int, *const fn(?*anyopaque, c_int, ) callconv(.c) [*c]const u8, *anyopaque, c_int, ) callconv(.c) c_int;
extern fn ImGui_TypingSelectFindNextSingleCharMatch(*TypingSelectRequest, c_int, *const fn(?*anyopaque, c_int, ) callconv(.c) [*c]const u8, *anyopaque, c_int, ) callconv(.c) c_int;
extern fn ImGui_TypingSelectFindBestLeadingMatch(*TypingSelectRequest, c_int, *const fn(?*anyopaque, c_int, ) callconv(.c) [*c]const u8, *anyopaque, ) callconv(.c) c_int;
extern fn ImGui_BeginBoxSelect(Rect, *Window, ID, MultiSelectFlags, ) callconv(.c) bool;
extern fn ImGui_EndBoxSelect(Rect, MultiSelectFlags, ) callconv(.c) void;
extern fn ImGui_MultiSelectItemHeader(ID, *bool, *ButtonFlags, ) callconv(.c) void;
extern fn ImGui_MultiSelectItemFooter(ID, *bool, *bool, ) callconv(.c) void;
extern fn ImGui_MultiSelectAddSetAll(*MultiSelectTempData, bool, ) callconv(.c) void;
extern fn ImGui_MultiSelectAddSetRange(*MultiSelectTempData, bool, c_int, SelectionUserData, SelectionUserData, ) callconv(.c) void;
extern fn ImGui_GetBoxSelectState(ID, ) callconv(.c) ?*BoxSelectState;
extern fn ImGui_GetMultiSelectState(ID, ) callconv(.c) ?*MultiSelectState;
extern fn ImGui_SetWindowClipRectBeforeSetChannel(*Window, Rect, ) callconv(.c) void;
extern fn ImGui_BeginColumns([*c]const u8, c_int, OldColumnFlags, ) callconv(.c) void;
extern fn ImGui_EndColumns() callconv(.c) void;
extern fn ImGui_PushColumnClipRect(c_int, ) callconv(.c) void;
extern fn ImGui_PushColumnsBackground() callconv(.c) void;
extern fn ImGui_PopColumnsBackground() callconv(.c) void;
extern fn ImGui_GetColumnsID([*c]const u8, c_int, ) callconv(.c) ID;
extern fn ImGui_FindOrCreateColumns(*Window, ID, ) callconv(.c) ?*OldColumns;
extern fn ImGui_GetColumnOffsetFromNorm(*const OldColumns, f32, ) callconv(.c) f32;
extern fn ImGui_GetColumnNormFromOffset(*const OldColumns, f32, ) callconv(.c) f32;
extern fn ImGui_TableOpenContextMenu() callconv(.c) void;
extern fn ImGui_TableOpenContextMenuEx(c_int, ) callconv(.c) void;
extern fn ImGui_TableSetColumnWidth(c_int, f32, ) callconv(.c) void;
extern fn ImGui_TableSetColumnSortDirection(c_int, SortDirection, bool, ) callconv(.c) void;
extern fn ImGui_TableGetHoveredRow() callconv(.c) c_int;
extern fn ImGui_TableGetHeaderRowHeight() callconv(.c) f32;
extern fn ImGui_TableGetHeaderAngledMaxLabelWidth() callconv(.c) f32;
extern fn ImGui_TablePushBackgroundChannel() callconv(.c) void;
extern fn ImGui_TablePopBackgroundChannel() callconv(.c) void;
extern fn ImGui_TablePushColumnChannel(c_int, ) callconv(.c) void;
extern fn ImGui_TablePopColumnChannel() callconv(.c) void;
extern fn ImGui_TableAngledHeadersRowEx(ID, f32, f32, *const TableHeaderData, c_int, ) callconv(.c) void;
extern fn ImGui_GetCurrentTable() callconv(.c) ?*Table;
extern fn ImGui_TableFindByID(ID, ) callconv(.c) ?*Table;
extern fn ImGui_BeginTableWithID([*c]const u8, ID, c_int, TableFlags, ) callconv(.c) bool;
extern fn ImGui_BeginTableWithIDEx([*c]const u8, ID, c_int, TableFlags, Vec2, f32, ) callconv(.c) bool;
extern fn ImGui_TableBeginInitMemory(*Table, c_int, ) callconv(.c) void;
extern fn ImGui_TableBeginApplyRequests(*Table, ) callconv(.c) void;
extern fn ImGui_TableSetupDrawChannels(*Table, ) callconv(.c) void;
extern fn ImGui_TableUpdateLayout(*Table, ) callconv(.c) void;
extern fn ImGui_TableUpdateBorders(*Table, ) callconv(.c) void;
extern fn ImGui_TableUpdateColumnsWeightFromWidth(*Table, ) callconv(.c) void;
extern fn ImGui_TableDrawBorders(*Table, ) callconv(.c) void;
extern fn ImGui_TableDrawDefaultContextMenu(*Table, TableFlags, ) callconv(.c) void;
extern fn ImGui_TableBeginContextMenuPopup(*Table, ) callconv(.c) bool;
extern fn ImGui_TableMergeDrawChannels(*Table, ) callconv(.c) void;
extern fn ImGui_TableGetInstanceData(*Table, c_int, ) callconv(.c) ?*TableInstanceData;
extern fn ImGui_TableGetInstanceID(*Table, c_int, ) callconv(.c) ID;
extern fn ImGui_TableSortSpecsSanitize(*Table, ) callconv(.c) void;
extern fn ImGui_TableSortSpecsBuild(*Table, ) callconv(.c) void;
extern fn ImGui_TableGetColumnNextSortDirection(*TableColumn, ) callconv(.c) SortDirection;
extern fn ImGui_TableFixColumnSortDirection(*Table, *TableColumn, ) callconv(.c) void;
extern fn ImGui_TableGetColumnWidthAuto(*Table, *TableColumn, ) callconv(.c) f32;
extern fn ImGui_TableBeginRow(*Table, ) callconv(.c) void;
extern fn ImGui_TableEndRow(*Table, ) callconv(.c) void;
extern fn ImGui_TableBeginCell(*Table, c_int, ) callconv(.c) void;
extern fn ImGui_TableEndCell(*Table, ) callconv(.c) void;
extern fn ImGui_TableGetCellBgRect(*const Table, c_int, ) callconv(.c) Rect;
extern fn ImGui_TableGetColumnNameImGuiTablePtr(*const Table, c_int, ) callconv(.c) [*c]const u8;
extern fn ImGui_TableGetColumnResizeID(*Table, c_int, ) callconv(.c) ID;
extern fn ImGui_TableGetColumnResizeIDEx(*Table, c_int, c_int, ) callconv(.c) ID;
extern fn ImGui_TableCalcMaxColumnWidth(*const Table, c_int, ) callconv(.c) f32;
extern fn ImGui_TableSetColumnWidthAutoSingle(*Table, c_int, ) callconv(.c) void;
extern fn ImGui_TableSetColumnWidthAutoAll(*Table, ) callconv(.c) void;
extern fn ImGui_TableRemove(*Table, ) callconv(.c) void;
extern fn ImGui_TableGcCompactTransientBuffers(*Table, ) callconv(.c) void;
extern fn ImGui_TableGcCompactTransientBuffersImGuiTableTempDataPtr(*TableTempData, ) callconv(.c) void;
extern fn ImGui_TableGcCompactSettings() callconv(.c) void;
extern fn ImGui_TableLoadSettings(*Table, ) callconv(.c) void;
extern fn ImGui_TableSaveSettings(*Table, ) callconv(.c) void;
extern fn ImGui_TableResetSettings(*Table, ) callconv(.c) void;
extern fn ImGui_TableGetBoundSettings(*Table, ) callconv(.c) ?*TableSettings;
extern fn ImGui_TableSettingsAddSettingsHandler() callconv(.c) void;
extern fn ImGui_TableSettingsCreate(ID, c_int, ) callconv(.c) ?*TableSettings;
extern fn ImGui_TableSettingsFindByID(ID, ) callconv(.c) ?*TableSettings;
extern fn ImGui_GetCurrentTabBar() callconv(.c) ?*TabBar;
extern fn ImGui_TabBarFindByID(ID, ) callconv(.c) ?*TabBar;
extern fn ImGui_TabBarRemove(*TabBar, ) callconv(.c) void;
extern fn ImGui_BeginTabBarEx(*TabBar, Rect, TabBarFlags, ) callconv(.c) bool;
extern fn ImGui_TabBarFindTabByID(*TabBar, ID, ) callconv(.c) ?*TabItem;
extern fn ImGui_TabBarFindTabByOrder(*TabBar, c_int, ) callconv(.c) ?*TabItem;
extern fn ImGui_TabBarFindMostRecentlySelectedTabForActiveWindow(*TabBar, ) callconv(.c) ?*TabItem;
extern fn ImGui_TabBarGetCurrentTab(*TabBar, ) callconv(.c) ?*TabItem;
extern fn ImGui_TabBarGetTabOrder(*TabBar, *TabItem, ) callconv(.c) c_int;
extern fn ImGui_TabBarGetTabName(*TabBar, *TabItem, ) callconv(.c) [*c]const u8;
extern fn ImGui_TabBarAddTab(*TabBar, TabItemFlags, *Window, ) callconv(.c) void;
extern fn ImGui_TabBarRemoveTab(*TabBar, ID, ) callconv(.c) void;
extern fn ImGui_TabBarCloseTab(*TabBar, *TabItem, ) callconv(.c) void;
extern fn ImGui_TabBarQueueFocus(*TabBar, *TabItem, ) callconv(.c) void;
extern fn ImGui_TabBarQueueFocusStr(*TabBar, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_TabBarQueueReorder(*TabBar, *TabItem, c_int, ) callconv(.c) void;
extern fn ImGui_TabBarQueueReorderFromMousePos(*TabBar, *TabItem, Vec2, ) callconv(.c) void;
extern fn ImGui_TabBarProcessReorder(*TabBar, ) callconv(.c) bool;
extern fn ImGui_TabItemEx(*TabBar, [*c]const u8, *bool, TabItemFlags, *Window, ) callconv(.c) bool;
extern fn ImGui_TabItemSpacing([*c]const u8, TabItemFlags, f32, ) callconv(.c) void;
extern fn ImGui_TabItemCalcSizeStr([*c]const u8, bool, ) callconv(.c) Vec2;
extern fn ImGui_TabItemCalcSize(*Window, ) callconv(.c) Vec2;
extern fn ImGui_TabItemBackground(*DrawList, Rect, TabItemFlags, U32, ) callconv(.c) void;
extern fn ImGui_TabItemLabelAndCloseButton(*DrawList, Rect, TabItemFlags, Vec2, [*c]const u8, ID, ID, bool, *bool, *bool, ) callconv(.c) void;
extern fn ImGui_RenderText(Vec2, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_RenderTextEx(Vec2, [*c]const u8, [*c]const u8, bool, ) callconv(.c) void;
extern fn ImGui_RenderTextWrapped(Vec2, [*c]const u8, [*c]const u8, f32, ) callconv(.c) void;
extern fn ImGui_RenderTextClipped(Vec2, Vec2, [*c]const u8, [*c]const u8, *const Vec2, ) callconv(.c) void;
extern fn ImGui_RenderTextClippedEx(Vec2, Vec2, [*c]const u8, [*c]const u8, *const Vec2, Vec2, ?*const Rect, ) callconv(.c) void;
extern fn ImGui_RenderTextClippedWithDrawList(*DrawList, Vec2, Vec2, [*c]const u8, [*c]const u8, *const Vec2, ) callconv(.c) void;
extern fn ImGui_RenderTextClippedWithDrawListEx(*DrawList, Vec2, Vec2, [*c]const u8, [*c]const u8, *const Vec2, Vec2, ?*const Rect, ) callconv(.c) void;
extern fn ImGui_RenderTextEllipsis(*DrawList, Vec2, Vec2, f32, [*c]const u8, [*c]const u8, *const Vec2, ) callconv(.c) void;
extern fn ImGui_RenderFrame(Vec2, Vec2, U32, ) callconv(.c) void;
extern fn ImGui_RenderFrameEx(Vec2, Vec2, U32, bool, f32, ) callconv(.c) void;
extern fn ImGui_RenderFrameBorder(Vec2, Vec2, ) callconv(.c) void;
extern fn ImGui_RenderFrameBorderEx(Vec2, Vec2, f32, ) callconv(.c) void;
extern fn ImGui_RenderColorRectWithAlphaCheckerboard(*DrawList, Vec2, Vec2, U32, f32, Vec2, ) callconv(.c) void;
extern fn ImGui_RenderColorRectWithAlphaCheckerboardEx(*DrawList, Vec2, Vec2, U32, f32, Vec2, f32, DrawFlags, ) callconv(.c) void;
extern fn ImGui_RenderNavCursor(Rect, ID, ) callconv(.c) void;
extern fn ImGui_RenderNavCursorEx(Rect, ID, NavRenderCursorFlags, ) callconv(.c) void;
extern fn ImGui_FindRenderedTextEnd([*c]const u8, ) callconv(.c) [*c]const u8;
extern fn ImGui_FindRenderedTextEndEx([*c]const u8, [*c]const u8, ) callconv(.c) [*c]const u8;
extern fn ImGui_RenderMouseCursor(Vec2, f32, MouseCursor, U32, U32, U32, ) callconv(.c) void;
extern fn ImGui_RenderArrow(*DrawList, Vec2, U32, Dir, ) callconv(.c) void;
extern fn ImGui_RenderArrowEx(*DrawList, Vec2, U32, Dir, f32, ) callconv(.c) void;
extern fn ImGui_RenderBullet(*DrawList, Vec2, U32, ) callconv(.c) void;
extern fn ImGui_RenderCheckMark(*DrawList, Vec2, U32, f32, ) callconv(.c) void;
extern fn ImGui_RenderArrowPointingAt(*DrawList, Vec2, Vec2, Dir, U32, ) callconv(.c) void;
extern fn ImGui_RenderArrowDockMenu(*DrawList, Vec2, f32, U32, ) callconv(.c) void;
extern fn ImGui_RenderRectFilledRangeH(*DrawList, Rect, U32, f32, f32, f32, ) callconv(.c) void;
extern fn ImGui_RenderRectFilledWithHole(*DrawList, Rect, Rect, U32, f32, ) callconv(.c) void;
extern fn ImGui_CalcRoundingFlagsForRectInRect(Rect, Rect, f32, ) callconv(.c) DrawFlags;
extern fn ImGui_TextEx([*c]const u8, ) callconv(.c) void;
extern fn ImGui_TextExEx([*c]const u8, [*c]const u8, TextFlags, ) callconv(.c) void;
extern fn ImGui_TextAligned(f32, f32, [*c]const u8, ..., ) callconv(.c) void;
extern fn ImGui_ButtonWithFlags([*c]const u8, ) callconv(.c) bool;
extern fn ImGui_ButtonWithFlagsEx([*c]const u8, Vec2, ButtonFlags, ) callconv(.c) bool;
extern fn ImGui_ArrowButtonEx([*c]const u8, Dir, Vec2, ButtonFlags, ) callconv(.c) bool;
extern fn ImGui_ImageButtonWithFlags(ID, TextureRef, Vec2, Vec2, Vec2, Vec4, Vec4, ButtonFlags, ) callconv(.c) bool;
extern fn ImGui_SeparatorEx(SeparatorFlags, ) callconv(.c) void;
extern fn ImGui_SeparatorExEx(SeparatorFlags, f32, ) callconv(.c) void;
extern fn ImGui_SeparatorTextEx(ID, [*c]const u8, [*c]const u8, f32, ) callconv(.c) void;
extern fn ImGui_CheckboxFlagsImS64Ptr([*c]const u8, *S64, S64, ) callconv(.c) bool;
extern fn ImGui_CheckboxFlagsImU64Ptr([*c]const u8, *U64, U64, ) callconv(.c) bool;
extern fn ImGui_CloseButton(ID, Vec2, ) callconv(.c) bool;
extern fn ImGui_CollapseButton(ID, Vec2, *DockNode, ) callconv(.c) bool;
extern fn ImGui_Scrollbar(Axis, ) callconv(.c) void;
extern fn ImGui_ScrollbarEx(Rect, ID, Axis, *S64, S64, S64, ) callconv(.c) bool;
extern fn ImGui_ScrollbarExEx(Rect, ID, Axis, *S64, S64, S64, DrawFlags, ) callconv(.c) bool;
extern fn ImGui_GetWindowScrollbarRect(*Window, Axis, ) callconv(.c) Rect;
extern fn ImGui_GetWindowScrollbarID(*Window, Axis, ) callconv(.c) ID;
extern fn ImGui_GetWindowResizeCornerID(*Window, c_int, ) callconv(.c) ID;
extern fn ImGui_GetWindowResizeBorderID(*Window, Dir, ) callconv(.c) ID;
extern fn ImGui_ButtonBehavior(Rect, ID, *bool, *bool, ButtonFlags, ) callconv(.c) bool;
extern fn ImGui_DragBehavior(ID, DataType, *anyopaque, f32, *const anyopaque, *const anyopaque, [*c]const u8, SliderFlags, ) callconv(.c) bool;
extern fn ImGui_SliderBehavior(Rect, ID, DataType, *anyopaque, *const anyopaque, *const anyopaque, [*c]const u8, SliderFlags, *Rect, ) callconv(.c) bool;
extern fn ImGui_SplitterBehavior(Rect, ID, Axis, *f32, *f32, f32, f32, ) callconv(.c) bool;
extern fn ImGui_SplitterBehaviorEx(Rect, ID, Axis, *f32, *f32, f32, f32, f32, f32, U32, ) callconv(.c) bool;
extern fn ImGui_TreeNodeBehavior(ID, TreeNodeFlags, [*c]const u8, ) callconv(.c) bool;
extern fn ImGui_TreeNodeBehaviorEx(ID, TreeNodeFlags, [*c]const u8, [*c]const u8, ) callconv(.c) bool;
extern fn ImGui_TreeNodeDrawLineToChildNode(Vec2, ) callconv(.c) void;
extern fn ImGui_TreeNodeDrawLineToTreePop(*const TreeNodeStackData, ) callconv(.c) void;
extern fn ImGui_TreePushOverrideID(ID, ) callconv(.c) void;
extern fn ImGui_TreeNodeGetOpen(ID, ) callconv(.c) bool;
extern fn ImGui_TreeNodeSetOpen(ID, bool, ) callconv(.c) void;
extern fn ImGui_TreeNodeUpdateNextOpen(ID, TreeNodeFlags, ) callconv(.c) bool;
extern fn ImGui_DataTypeGetInfo(DataType, ) callconv(.c) ?*const DataTypeInfo;
extern fn ImGui_DataTypeFormatString(*u8, c_int, DataType, *const anyopaque, [*c]const u8, ) callconv(.c) c_int;
extern fn ImGui_DataTypeApplyOp(DataType, c_int, *anyopaque, *const anyopaque, *const anyopaque, ) callconv(.c) void;
extern fn ImGui_DataTypeApplyFromText([*c]const u8, DataType, *anyopaque, [*c]const u8, ) callconv(.c) bool;
extern fn ImGui_DataTypeApplyFromTextEx([*c]const u8, DataType, *anyopaque, [*c]const u8, ?*anyopaque, ) callconv(.c) bool;
extern fn ImGui_DataTypeCompare(DataType, *const anyopaque, *const anyopaque, ) callconv(.c) c_int;
extern fn ImGui_DataTypeClamp(DataType, *anyopaque, *const anyopaque, *const anyopaque, ) callconv(.c) bool;
extern fn ImGui_DataTypeIsZero(DataType, *const anyopaque, ) callconv(.c) bool;
extern fn ImGui_InputTextWithHintAndSize([*c]const u8, [*c]const u8, *u8, c_int, Vec2, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_InputTextWithHintAndSizeEx([*c]const u8, [*c]const u8, *u8, c_int, Vec2, InputTextFlags, InputTextCallback, ?*anyopaque, ) callconv(.c) bool;
extern fn ImGui_InputTextDeactivateHook(ID, ) callconv(.c) void;
extern fn ImGui_TempInputText(Rect, ID, [*c]const u8, *u8, c_int, InputTextFlags, ) callconv(.c) bool;
extern fn ImGui_TempInputScalar(Rect, ID, [*c]const u8, DataType, *anyopaque, [*c]const u8, ) callconv(.c) bool;
extern fn ImGui_TempInputScalarEx(Rect, ID, [*c]const u8, DataType, *anyopaque, [*c]const u8, ?*const anyopaque, ?*const anyopaque, ) callconv(.c) bool;
extern fn ImGui_TempInputIsActive(ID, ) callconv(.c) bool;
extern fn ImGui_GetInputTextState(ID, ) callconv(.c) ?*InputTextState;
extern fn ImGui_SetNextItemRefVal(DataType, *anyopaque, ) callconv(.c) void;
extern fn ImGui_IsItemActiveAsInputText() callconv(.c) bool;
extern fn ImGui_ColorTooltip([*c]const u8, *const f32, ColorEditFlags, ) callconv(.c) void;
extern fn ImGui_ColorEditOptionsPopup(*const f32, ColorEditFlags, ) callconv(.c) void;
extern fn ImGui_ColorPickerOptionsPopup(*const f32, ColorEditFlags, ) callconv(.c) void;
extern fn ImGui_PlotEx(PlotType, [*c]const u8, *const fn(?*anyopaque, c_int, ) callconv(.c) f32, *anyopaque, c_int, c_int, [*c]const u8, f32, f32, Vec2, ) callconv(.c) c_int;
extern fn ImGui_ShadeVertsLinearColorGradientKeepAlpha(*DrawList, c_int, c_int, Vec2, Vec2, U32, U32, ) callconv(.c) void;
extern fn ImGui_ShadeVertsLinearUV(*DrawList, c_int, c_int, Vec2, Vec2, Vec2, Vec2, bool, ) callconv(.c) void;
extern fn ImGui_ShadeVertsTransformPos(*DrawList, c_int, c_int, Vec2, f32, f32, Vec2, ) callconv(.c) void;
extern fn ImGui_GcCompactTransientMiscBuffers() callconv(.c) void;
extern fn ImGui_GcCompactTransientWindowBuffers(*Window, ) callconv(.c) void;
extern fn ImGui_GcAwakeTransientWindowBuffers(*Window, ) callconv(.c) void;
extern fn ImGui_ErrorLog([*c]const u8, ) callconv(.c) bool;
extern fn ImGui_ErrorRecoveryStoreState(*ErrorRecoveryState, ) callconv(.c) void;
extern fn ImGui_ErrorRecoveryTryToRecoverState(*const ErrorRecoveryState, ) callconv(.c) void;
extern fn ImGui_ErrorRecoveryTryToRecoverWindowState(*const ErrorRecoveryState, ) callconv(.c) void;
extern fn ImGui_ErrorCheckUsingSetCursorPosToExtendParentBoundaries() callconv(.c) void;
extern fn ImGui_ErrorCheckEndFrameFinalizeErrorTooltip() callconv(.c) void;
extern fn ImGui_BeginErrorTooltip() callconv(.c) bool;
extern fn ImGui_EndErrorTooltip() callconv(.c) void;
extern fn ImGui_DebugAllocHook(*DebugAllocInfo, c_int, *anyopaque, usize, ) callconv(.c) void;
extern fn ImGui_DebugDrawCursorPos() callconv(.c) void;
extern fn ImGui_DebugDrawCursorPosEx(U32, ) callconv(.c) void;
extern fn ImGui_DebugDrawLineExtents() callconv(.c) void;
extern fn ImGui_DebugDrawLineExtentsEx(U32, ) callconv(.c) void;
extern fn ImGui_DebugDrawItemRect() callconv(.c) void;
extern fn ImGui_DebugDrawItemRectEx(U32, ) callconv(.c) void;
extern fn ImGui_DebugTextUnformattedWithLocateItem([*c]const u8, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_DebugLocateItem(ID, ) callconv(.c) void;
extern fn ImGui_DebugLocateItemOnHover(ID, ) callconv(.c) void;
extern fn ImGui_DebugLocateItemResolveWithLastItem() callconv(.c) void;
extern fn ImGui_DebugBreakClearData() callconv(.c) void;
extern fn ImGui_DebugBreakButton([*c]const u8, [*c]const u8, ) callconv(.c) bool;
extern fn ImGui_DebugBreakButtonTooltip(bool, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_ShowFontAtlas(*FontAtlas, ) callconv(.c) void;
extern fn ImGui_DebugHookIdInfo(ID, DataType, *const anyopaque, *const anyopaque, ) callconv(.c) void;
extern fn ImGui_DebugNodeColumns(*OldColumns, ) callconv(.c) void;
extern fn ImGui_DebugNodeDockNode(*DockNode, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_DebugNodeDrawList(*Window, *ViewportP, *const DrawList, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_DebugNodeDrawCmdShowMeshAndBoundingBox(*DrawList, *const DrawList, *const DrawCmd, bool, bool, ) callconv(.c) void;
extern fn ImGui_DebugNodeFont(*Font, ) callconv(.c) void;
extern fn ImGui_DebugNodeFontGlyphesForSrcMask(*Font, *FontBaked, c_int, ) callconv(.c) void;
extern fn ImGui_DebugNodeFontGlyph(*Font, *const FontGlyph, ) callconv(.c) void;
extern fn ImGui_DebugNodeTexture(*TextureData, c_int, ) callconv(.c) void;
extern fn ImGui_DebugNodeTextureEx(*TextureData, c_int, ?*const FontAtlasRect, ) callconv(.c) void;
extern fn ImGui_DebugNodeStorage(*Storage, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_DebugNodeTabBar(*TabBar, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_DebugNodeTable(*Table, ) callconv(.c) void;
extern fn ImGui_DebugNodeTableSettings(*TableSettings, ) callconv(.c) void;
extern fn ImGui_DebugNodeInputTextState(*InputTextState, ) callconv(.c) void;
extern fn ImGui_DebugNodeTypingSelectState(*TypingSelectState, ) callconv(.c) void;
extern fn ImGui_DebugNodeMultiSelectState(*MultiSelectState, ) callconv(.c) void;
extern fn ImGui_DebugNodeWindow(*Window, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_DebugNodeWindowSettings(*WindowSettings, ) callconv(.c) void;
extern fn ImGui_DebugNodeWindowsList(*VectorImGuiWindowPtr, [*c]const u8, ) callconv(.c) void;
extern fn ImGui_DebugNodeWindowsListByBeginStackParent(*?*Window, c_int, *Window, ) callconv(.c) void;
extern fn ImGui_DebugNodeViewport(*ViewportP, ) callconv(.c) void;
extern fn ImGui_DebugNodePlatformMonitor(*PlatformMonitor, [*c]const u8, c_int, ) callconv(.c) void;
extern fn ImGui_DebugRenderKeyboardPreview(*DrawList, ) callconv(.c) void;
extern fn ImGui_DebugRenderViewportThumbnail(*DrawList, *ViewportP, Rect, ) callconv(.c) void;
extern fn cImFontAtlasGetFontLoaderForStbTruetype() callconv(.c) ?*const FontLoader;
extern fn cImFontAtlasRectId_GetIndex(FontAtlasRectId, ) callconv(.c) c_int;
extern fn cImFontAtlasRectId_GetGeneration(FontAtlasRectId, ) callconv(.c) c_uint;
extern fn cImFontAtlasRectId_Make(c_int, c_int, ) callconv(.c) FontAtlasRectId;
extern fn cImFontAtlasBuildInit(*FontAtlas, ) callconv(.c) void;
extern fn cImFontAtlasBuildDestroy(*FontAtlas, ) callconv(.c) void;
extern fn cImFontAtlasBuildMain(*FontAtlas, ) callconv(.c) void;
extern fn cImFontAtlasBuildSetupFontLoader(*FontAtlas, *const FontLoader, ) callconv(.c) void;
extern fn cImFontAtlasBuildNotifySetFont(*FontAtlas, *Font, *Font, ) callconv(.c) void;
extern fn cImFontAtlasBuildUpdatePointers(*FontAtlas, ) callconv(.c) void;
extern fn cImFontAtlasBuildRenderBitmapFromString(*FontAtlas, c_int, c_int, c_int, c_int, [*c]const u8, u8, ) callconv(.c) void;
extern fn cImFontAtlasBuildClear(*FontAtlas, ) callconv(.c) void;
extern fn cImFontAtlasTextureAdd(*FontAtlas, c_int, c_int, ) callconv(.c) ?*TextureData;
extern fn cImFontAtlasTextureMakeSpace(*FontAtlas, ) callconv(.c) void;
extern fn cImFontAtlasTextureRepack(*FontAtlas, c_int, c_int, ) callconv(.c) void;
extern fn cImFontAtlasTextureGrow(*FontAtlas, ) callconv(.c) void;
extern fn cImFontAtlasTextureGrowEx(*FontAtlas, c_int, c_int, ) callconv(.c) void;
extern fn cImFontAtlasTextureCompact(*FontAtlas, ) callconv(.c) void;
extern fn cImFontAtlasTextureGetSizeEstimate(*FontAtlas, ) callconv(.c) Vec2i;
extern fn cImFontAtlasBuildSetupFontSpecialGlyphs(*FontAtlas, *Font, *FontConfig, ) callconv(.c) void;
extern fn cImFontAtlasBuildLegacyPreloadAllGlyphRanges(*FontAtlas, ) callconv(.c) void;
extern fn cImFontAtlasBuildGetOversampleFactors(*FontConfig, *FontBaked, *c_int, *c_int, ) callconv(.c) void;
extern fn cImFontAtlasBuildDiscardBakes(*FontAtlas, c_int, ) callconv(.c) void;
extern fn cImFontAtlasFontSourceInit(*FontAtlas, *FontConfig, ) callconv(.c) bool;
extern fn cImFontAtlasFontSourceAddToFont(*FontAtlas, *Font, *FontConfig, ) callconv(.c) void;
extern fn cImFontAtlasFontDestroySourceData(*FontAtlas, *FontConfig, ) callconv(.c) void;
extern fn cImFontAtlasFontInitOutput(*FontAtlas, *Font, ) callconv(.c) bool;
extern fn cImFontAtlasFontDestroyOutput(*FontAtlas, *Font, ) callconv(.c) void;
extern fn cImFontAtlasFontDiscardBakes(*FontAtlas, *Font, c_int, ) callconv(.c) void;
extern fn cImFontAtlasBakedGetId(ID, f32, f32, ) callconv(.c) ID;
extern fn cImFontAtlasBakedGetOrAdd(*FontAtlas, *Font, f32, f32, ) callconv(.c) ?*FontBaked;
extern fn cImFontAtlasBakedGetClosestMatch(*FontAtlas, *Font, f32, f32, ) callconv(.c) ?*FontBaked;
extern fn cImFontAtlasBakedAdd(*FontAtlas, *Font, f32, f32, ID, ) callconv(.c) ?*FontBaked;
extern fn cImFontAtlasBakedDiscard(*FontAtlas, *Font, *FontBaked, ) callconv(.c) void;
extern fn cImFontAtlasBakedAddFontGlyph(*FontAtlas, *FontBaked, *FontConfig, *const FontGlyph, ) callconv(.c) ?*FontGlyph;
extern fn cImFontAtlasBakedAddFontGlyphAdvancedX(*FontAtlas, *FontBaked, *FontConfig, Wchar, f32, ) callconv(.c) void;
extern fn cImFontAtlasBakedDiscardFontGlyph(*FontAtlas, *Font, *FontBaked, *FontGlyph, ) callconv(.c) void;
extern fn cImFontAtlasBakedSetFontGlyphBitmap(*FontAtlas, *FontBaked, *FontConfig, *FontGlyph, *TextureRect, *const u8, TextureFormat, c_int, ) callconv(.c) void;
extern fn cImFontAtlasPackInit(*FontAtlas, ) callconv(.c) void;
extern fn cImFontAtlasPackAddRect(*FontAtlas, c_int, c_int, ) callconv(.c) FontAtlasRectId;
extern fn cImFontAtlasPackAddRectEx(*FontAtlas, c_int, c_int, ?*FontAtlasRectEntry, ) callconv(.c) FontAtlasRectId;
extern fn cImFontAtlasPackGetRect(*FontAtlas, FontAtlasRectId, ) callconv(.c) ?*TextureRect;
extern fn cImFontAtlasPackGetRectSafe(*FontAtlas, FontAtlasRectId, ) callconv(.c) ?*TextureRect;
extern fn cImFontAtlasPackDiscardRect(*FontAtlas, FontAtlasRectId, ) callconv(.c) void;
extern fn cImFontAtlasUpdateNewFrame(*FontAtlas, c_int, bool, ) callconv(.c) void;
extern fn cImFontAtlasAddDrawListSharedData(*FontAtlas, *DrawListSharedData, ) callconv(.c) void;
extern fn cImFontAtlasRemoveDrawListSharedData(*FontAtlas, *DrawListSharedData, ) callconv(.c) void;
extern fn cImFontAtlasUpdateDrawListsTextures(*FontAtlas, TextureRef, TextureRef, ) callconv(.c) void;
extern fn cImFontAtlasUpdateDrawListsSharedData(*FontAtlas, ) callconv(.c) void;
extern fn cImFontAtlasTextureBlockConvert(*const u8, TextureFormat, c_int, *u8, TextureFormat, c_int, c_int, c_int, ) callconv(.c) void;
extern fn cImFontAtlasTextureBlockPostProcess(*FontAtlasPostProcessData, ) callconv(.c) void;
extern fn cImFontAtlasTextureBlockPostProcessMultiply(*FontAtlasPostProcessData, f32, ) callconv(.c) void;
extern fn cImFontAtlasTextureBlockFill(*TextureData, c_int, c_int, c_int, c_int, U32, ) callconv(.c) void;
extern fn cImFontAtlasTextureBlockCopy(*TextureData, c_int, c_int, *TextureData, c_int, c_int, c_int, c_int, ) callconv(.c) void;
extern fn cImFontAtlasTextureBlockQueueUpload(*FontAtlas, *TextureData, c_int, c_int, c_int, c_int, ) callconv(.c) void;
extern fn cImTextureDataGetFormatBytesPerPixel(TextureFormat, ) callconv(.c) c_int;
extern fn cImTextureDataGetStatusName(TextureStatus, ) callconv(.c) [*c]const u8;
extern fn cImTextureDataGetFormatName(TextureFormat, ) callconv(.c) [*c]const u8;
extern fn cImFontAtlasDebugLogTextureRequests(*FontAtlas, ) callconv(.c) void;
extern fn cImFontAtlasGetMouseCursorTexData(*FontAtlas, MouseCursor, *Vec2, *Vec2, *[2]Vec2, *[2]Vec2, ) callconv(.c) bool;
extern fn cImGuiTestEngineHook_ItemAdd(*Context, ID, Rect, *const LastItemData, ) callconv(.c) void;
extern fn cImGuiTestEngineHook_ItemInfo(*Context, ID, [*c]const u8, ItemStatusFlags, ) callconv(.c) void;
extern fn cImGuiTestEngineHook_Log(*Context, [*c]const u8, ..., ) callconv(.c) void;
extern fn cImGuiTestEngine_FindItemDebugLabel(*Context, ID, ) callconv(.c) [*c]const u8;
pub const hashData = cImHashData;
pub const hashDataEx = cImHashDataEx;
pub const hashStr = cImHashStr;
pub const hashStrEx = cImHashStrEx;
pub const hashSkipUncontributingPrefix = cImHashSkipUncontributingPrefix;
pub const alphaBlendColors = cImAlphaBlendColors;
pub const isPowerOfTwo = cImIsPowerOfTwo;
pub const isPowerOfTwoImU64 = cImIsPowerOfTwoImU64;
pub const upperPowerOfTwo = cImUpperPowerOfTwo;
pub const countSetBits = cImCountSetBits;
pub const stricmp = cImStricmp;
pub const strnicmp = cImStrnicmp;
pub const strncpy = cImStrncpy;
pub const strdup = cImStrdup;
pub const memdup = cImMemdup;
pub const strdupcpy = cImStrdupcpy;
pub const strchrRange = cImStrchrRange;
pub const streolRange = cImStreolRange;
pub const stristr = cImStristr;
pub const strTrimBlanks = cImStrTrimBlanks;
pub const strSkipBlank = cImStrSkipBlank;
pub const strlenW = cImStrlenW;
pub const strbol = cImStrbol;
pub const toUpper = cImToUpper;
pub const charIsBlankA = cImCharIsBlankA;
pub const charIsBlankW = cImCharIsBlankW;
pub const charIsXdigitA = cImCharIsXdigitA;
pub const formatString = cImFormatString;
pub const formatStringToTempBuffer = cImFormatStringToTempBuffer;
pub const parseFormatFindStart = cImParseFormatFindStart;
pub const parseFormatFindEnd = cImParseFormatFindEnd;
pub const parseFormatTrimDecorations = cImParseFormatTrimDecorations;
pub const parseFormatSanitizeForPrinting = cImParseFormatSanitizeForPrinting;
pub const parseFormatSanitizeForScanning = cImParseFormatSanitizeForScanning;
pub const parseFormatPrecision = cImParseFormatPrecision;
pub const textCharToUtf8 = cImTextCharToUtf8;
pub const textStrToUtf8 = cImTextStrToUtf8;
pub const textCharFromUtf8 = cImTextCharFromUtf8;
pub const textStrFromUtf8 = cImTextStrFromUtf8;
pub const textStrFromUtf8Ex = cImTextStrFromUtf8Ex;
pub const textCountCharsFromUtf8 = cImTextCountCharsFromUtf8;
pub const textCountUtf8BytesFromChar = cImTextCountUtf8BytesFromChar;
pub const textCountUtf8BytesFromStr = cImTextCountUtf8BytesFromStr;
pub const textFindPreviousUtf8Codepoint = cImTextFindPreviousUtf8Codepoint;
pub const textFindValidUtf8CodepointEnd = cImTextFindValidUtf8CodepointEnd;
pub const textCountLines = cImTextCountLines;
pub const fontCalcTextSizeEx = cImFontCalcTextSizeEx;
pub const fontCalcWordWrapPositionEx = cImFontCalcWordWrapPositionEx;
pub const textCalcWordWrapNextLineStart = cImTextCalcWordWrapNextLineStart;
pub const fileLoadToMemory = cImFileLoadToMemory;
pub const fileLoadToMemoryEx = cImFileLoadToMemoryEx;
pub const pow = cImPow;
pub const powDouble = cImPowDouble;
pub const log = cImLog;
pub const logDouble = cImLogDouble;
pub const abs = cImAbs;
pub const absFloat = cImAbsFloat;
pub const absDouble = cImAbsDouble;
pub const sign = cImSign;
pub const signDouble = cImSignDouble;
pub const rsqrt = cImRsqrt;
pub const rsqrtDouble = cImRsqrtDouble;
pub const min = cImMin;
pub const max = cImMax;
pub const clamp = cImClamp;
pub const lerp = cImLerp;
pub const lerpImVec2 = cImLerpImVec2;
pub const lerpImVec4 = cImLerpImVec4;
pub const saturate = cImSaturate;
pub const lengthSqr = cImLengthSqr;
pub const lengthSqrImVec4 = cImLengthSqrImVec4;
pub const invLength = cImInvLength;
pub const trunc = cImTrunc;
pub const truncImVec2 = cImTruncImVec2;
pub const floor = cImFloor;
pub const floorImVec2 = cImFloorImVec2;
pub const trunc64 = cImTrunc64;
pub const round64 = cImRound64;
pub const modPositive = cImModPositive;
pub const dot = cImDot;
pub const rotate = cImRotate;
pub const linearSweep = cImLinearSweep;
pub const linearRemapClamp = cImLinearRemapClamp;
pub const mul = cImMul;
pub const isFloatAboveGuaranteedIntegerPrecision = cImIsFloatAboveGuaranteedIntegerPrecision;
pub const exponentialMovingAverage = cImExponentialMovingAverage;
pub const bezierCubicCalc = cImBezierCubicCalc;
pub const bezierCubicClosestPoint = cImBezierCubicClosestPoint;
pub const bezierCubicClosestPointCasteljau = cImBezierCubicClosestPointCasteljau;
pub const bezierQuadraticCalc = cImBezierQuadraticCalc;
pub const lineClosestPoint = cImLineClosestPoint;
pub const triangleContainsPoint = cImTriangleContainsPoint;
pub const triangleClosestPoint = cImTriangleClosestPoint;
pub const triangleBarycentricCoords = cImTriangleBarycentricCoords;
pub const triangleArea = cImTriangleArea;
pub const triangleIsClockwise = cImTriangleIsClockwise;
pub const bitArrayGetStorageSizeInBytes = cImBitArrayGetStorageSizeInBytes;
pub const bitArrayClearAllBits = cImBitArrayClearAllBits;
pub const bitArrayTestBit = cImBitArrayTestBit;
pub const bitArrayClearBit = cImBitArrayClearBit;
pub const bitArraySetBit = cImBitArraySetBit;
pub const bitArraySetBitRange = cImBitArraySetBitRange;
pub const lowerBound = cImLowerBound;
pub const getIOImGuiContextPtr = ImGui_GetIOImGuiContextPtr;
pub const getPlatformIOImGuiContextPtr = ImGui_GetPlatformIOImGuiContextPtr;
pub const getCurrentWindowRead = ImGui_GetCurrentWindowRead;
pub const getCurrentWindow = ImGui_GetCurrentWindow;
pub const findWindowByID = ImGui_FindWindowByID;
pub const findWindowByName = ImGui_FindWindowByName;
pub const updateWindowParentAndRootLinks = ImGui_UpdateWindowParentAndRootLinks;
pub const updateWindowSkipRefresh = ImGui_UpdateWindowSkipRefresh;
pub const calcWindowNextAutoFitSize = ImGui_CalcWindowNextAutoFitSize;
pub const isWindowChildOf = ImGui_IsWindowChildOf;
pub const isWindowInBeginStack = ImGui_IsWindowInBeginStack;
pub const isWindowWithinBeginStackOf = ImGui_IsWindowWithinBeginStackOf;
pub const isWindowAbove = ImGui_IsWindowAbove;
pub const isWindowNavFocusable = ImGui_IsWindowNavFocusable;
pub const setWindowPosImGuiWindowPtr = ImGui_SetWindowPosImGuiWindowPtr;
pub const setWindowSizeImGuiWindowPtr = ImGui_SetWindowSizeImGuiWindowPtr;
pub const setWindowCollapsedImGuiWindowPtr = ImGui_SetWindowCollapsedImGuiWindowPtr;
pub const setWindowHitTestHole = ImGui_SetWindowHitTestHole;
pub const setWindowHiddenAndSkipItemsForCurrentFrame = ImGui_SetWindowHiddenAndSkipItemsForCurrentFrame;
pub const setWindowParentWindowForFocusRoute = ImGui_SetWindowParentWindowForFocusRoute;
pub const windowRectAbsToRel = ImGui_WindowRectAbsToRel;
pub const windowRectRelToAbs = ImGui_WindowRectRelToAbs;
pub const windowPosAbsToRel = ImGui_WindowPosAbsToRel;
pub const windowPosRelToAbs = ImGui_WindowPosRelToAbs;
pub const focusWindow = ImGui_FocusWindow;
pub const focusTopMostWindowUnderOne = ImGui_FocusTopMostWindowUnderOne;
pub const bringWindowToFocusFront = ImGui_BringWindowToFocusFront;
pub const bringWindowToDisplayFront = ImGui_BringWindowToDisplayFront;
pub const bringWindowToDisplayBack = ImGui_BringWindowToDisplayBack;
pub const bringWindowToDisplayBehind = ImGui_BringWindowToDisplayBehind;
pub const findWindowDisplayIndex = ImGui_FindWindowDisplayIndex;
pub const findBottomMostVisibleWindowWithinBeginStack = ImGui_FindBottomMostVisibleWindowWithinBeginStack;
pub const setNextWindowRefreshPolicy = ImGui_SetNextWindowRefreshPolicy;
pub const registerUserTexture = ImGui_RegisterUserTexture;
pub const unregisterUserTexture = ImGui_UnregisterUserTexture;
pub const registerFontAtlas = ImGui_RegisterFontAtlas;
pub const unregisterFontAtlas = ImGui_UnregisterFontAtlas;
pub const setCurrentFont = ImGui_SetCurrentFont;
pub const updateCurrentFontSize = ImGui_UpdateCurrentFontSize;
pub const setFontRasterizerDensity = ImGui_SetFontRasterizerDensity;
pub const getFontRasterizerDensity = ImGui_GetFontRasterizerDensity;
pub const getRoundedFontSize = ImGui_GetRoundedFontSize;
pub const getDefaultFont = ImGui_GetDefaultFont;
pub const pushPasswordFont = ImGui_PushPasswordFont;
pub const popPasswordFont = ImGui_PopPasswordFont;
pub const getForegroundDrawListImGuiWindowPtr = ImGui_GetForegroundDrawListImGuiWindowPtr;
pub const addDrawListToDrawDataEx = ImGui_AddDrawListToDrawDataEx;
pub const initialize = ImGui_Initialize;
pub const shutdown = ImGui_Shutdown;
pub const updateInputEvents = ImGui_UpdateInputEvents;
pub const updateHoveredWindowAndCaptureFlags = ImGui_UpdateHoveredWindowAndCaptureFlags;
pub const findHoveredWindowEx = ImGui_FindHoveredWindowEx;
pub const startMouseMovingWindow = ImGui_StartMouseMovingWindow;
pub const startMouseMovingWindowOrNode = ImGui_StartMouseMovingWindowOrNode;
pub const stopMouseMovingWindow = ImGui_StopMouseMovingWindow;
pub const updateMouseMovingWindowNewFrame = ImGui_UpdateMouseMovingWindowNewFrame;
pub const updateMouseMovingWindowEndFrame = ImGui_UpdateMouseMovingWindowEndFrame;
pub const addContextHook = ImGui_AddContextHook;
pub const removeContextHook = ImGui_RemoveContextHook;
pub const callContextHooks = ImGui_CallContextHooks;
pub const translateWindowsInViewport = ImGui_TranslateWindowsInViewport;
pub const scaleWindowsInViewport = ImGui_ScaleWindowsInViewport;
pub const destroyPlatformWindow = ImGui_DestroyPlatformWindow;
pub const setWindowViewport = ImGui_SetWindowViewport;
pub const setCurrentViewport = ImGui_SetCurrentViewport;
pub const getViewportPlatformMonitor = ImGui_GetViewportPlatformMonitor;
pub const findHoveredViewportFromPlatformWindowStack = ImGui_FindHoveredViewportFromPlatformWindowStack;
pub const markIniSettingsDirty = ImGui_MarkIniSettingsDirty;
pub const markIniSettingsDirtyImGuiWindowPtr = ImGui_MarkIniSettingsDirtyImGuiWindowPtr;
pub const clearIniSettings = ImGui_ClearIniSettings;
pub const addSettingsHandler = ImGui_AddSettingsHandler;
pub const removeSettingsHandler = ImGui_RemoveSettingsHandler;
pub const findSettingsHandler = ImGui_FindSettingsHandler;
pub const createNewWindowSettings = ImGui_CreateNewWindowSettings;
pub const findWindowSettingsByID = ImGui_FindWindowSettingsByID;
pub const findWindowSettingsByWindow = ImGui_FindWindowSettingsByWindow;
pub const clearWindowSettings = ImGui_ClearWindowSettings;
pub const localizeRegisterEntries = ImGui_LocalizeRegisterEntries;
pub const localizeGetMsg = ImGui_LocalizeGetMsg;
pub const setScrollXImGuiWindowPtr = ImGui_SetScrollXImGuiWindowPtr;
pub const setScrollYImGuiWindowPtr = ImGui_SetScrollYImGuiWindowPtr;
pub const setScrollFromPosXImGuiWindowPtr = ImGui_SetScrollFromPosXImGuiWindowPtr;
pub const setScrollFromPosYImGuiWindowPtr = ImGui_SetScrollFromPosYImGuiWindowPtr;
pub const scrollToItem = ImGui_ScrollToItem;
pub const scrollToRect = ImGui_ScrollToRect;
pub const scrollToRectEx = ImGui_ScrollToRectEx;
pub const scrollToBringRectIntoView = ImGui_ScrollToBringRectIntoView;
pub const getItemStatusFlags = ImGui_GetItemStatusFlags;
pub const getItemFlags = ImGui_GetItemFlags;
pub const getActiveID = ImGui_GetActiveID;
pub const getFocusID = ImGui_GetFocusID;
pub const setActiveID = ImGui_SetActiveID;
pub const setFocusID = ImGui_SetFocusID;
pub const clearActiveID = ImGui_ClearActiveID;
pub const getHoveredID = ImGui_GetHoveredID;
pub const setHoveredID = ImGui_SetHoveredID;
pub const keepAliveID = ImGui_KeepAliveID;
pub const markItemEdited = ImGui_MarkItemEdited;
pub const pushOverrideID = ImGui_PushOverrideID;
pub const getIDWithSeedStr = ImGui_GetIDWithSeedStr;
pub const getIDWithSeed = ImGui_GetIDWithSeed;
pub const itemSize = ImGui_ItemSize;
pub const itemSizeEx = ImGui_ItemSizeEx;
pub const itemSizeImRect = ImGui_ItemSizeImRect;
pub const itemSizeImRectEx = ImGui_ItemSizeImRectEx;
pub const itemAdd = ImGui_ItemAdd;
pub const itemAddEx = ImGui_ItemAddEx;
pub const itemHoverable = ImGui_ItemHoverable;
pub const isWindowContentHoverable = ImGui_IsWindowContentHoverable;
pub const isClippedEx = ImGui_IsClippedEx;
pub const setLastItemData = ImGui_SetLastItemData;
pub const calcItemSize = ImGui_CalcItemSize;
pub const calcWrapWidthForPos = ImGui_CalcWrapWidthForPos;
pub const pushMultiItemsWidths = ImGui_PushMultiItemsWidths;
pub const shrinkWidths = ImGui_ShrinkWidths;
pub const calcClipRectVisibleItemsY = ImGui_CalcClipRectVisibleItemsY;
pub const getStyleVarInfo = ImGui_GetStyleVarInfo;
pub const beginDisabledOverrideReenable = ImGui_BeginDisabledOverrideReenable;
pub const endDisabledOverrideReenable = ImGui_EndDisabledOverrideReenable;
pub const logBegin = ImGui_LogBegin;
pub const logToBuffer = ImGui_LogToBuffer;
pub const logToBufferEx = ImGui_LogToBufferEx;
pub const logRenderedText = ImGui_LogRenderedText;
pub const logRenderedTextEx = ImGui_LogRenderedTextEx;
pub const logSetNextTextDecoration = ImGui_LogSetNextTextDecoration;
pub const beginChildEx = ImGui_BeginChildEx;
pub const beginPopupEx = ImGui_BeginPopupEx;
pub const beginPopupMenuEx = ImGui_BeginPopupMenuEx;
pub const openPopupEx = ImGui_OpenPopupEx;
pub const openPopupExEx = ImGui_OpenPopupExEx;
pub const closePopupToLevel = ImGui_ClosePopupToLevel;
pub const closePopupsOverWindow = ImGui_ClosePopupsOverWindow;
pub const closePopupsExceptModals = ImGui_ClosePopupsExceptModals;
pub const isPopupOpenID = ImGui_IsPopupOpenID;
pub const getPopupAllowedExtentRect = ImGui_GetPopupAllowedExtentRect;
pub const getTopMostPopupModal = ImGui_GetTopMostPopupModal;
pub const getTopMostAndVisiblePopupModal = ImGui_GetTopMostAndVisiblePopupModal;
pub const findBlockingModal = ImGui_FindBlockingModal;
pub const findBestWindowPosForPopup = ImGui_FindBestWindowPosForPopup;
pub const findBestWindowPosForPopupEx = ImGui_FindBestWindowPosForPopupEx;
pub const beginTooltipEx = ImGui_BeginTooltipEx;
pub const beginTooltipHidden = ImGui_BeginTooltipHidden;
pub const beginViewportSideBar = ImGui_BeginViewportSideBar;
pub const beginMenuWithIcon = ImGui_BeginMenuWithIcon;
pub const beginMenuWithIconEx = ImGui_BeginMenuWithIconEx;
pub const menuItemWithIcon = ImGui_MenuItemWithIcon;
pub const menuItemWithIconEx = ImGui_MenuItemWithIconEx;
pub const beginComboPopup = ImGui_BeginComboPopup;
pub const beginComboPreview = ImGui_BeginComboPreview;
pub const endComboPreview = ImGui_EndComboPreview;
pub const navInitWindow = ImGui_NavInitWindow;
pub const navInitRequestApplyResult = ImGui_NavInitRequestApplyResult;
pub const navMoveRequestButNoResultYet = ImGui_NavMoveRequestButNoResultYet;
pub const navMoveRequestSubmit = ImGui_NavMoveRequestSubmit;
pub const navMoveRequestForward = ImGui_NavMoveRequestForward;
pub const navMoveRequestResolveWithLastItem = ImGui_NavMoveRequestResolveWithLastItem;
pub const navMoveRequestResolveWithPastTreeNode = ImGui_NavMoveRequestResolveWithPastTreeNode;
pub const navMoveRequestCancel = ImGui_NavMoveRequestCancel;
pub const navMoveRequestApplyResult = ImGui_NavMoveRequestApplyResult;
pub const navMoveRequestTryWrapping = ImGui_NavMoveRequestTryWrapping;
pub const navHighlightActivated = ImGui_NavHighlightActivated;
pub const navClearPreferredPosForAxis = ImGui_NavClearPreferredPosForAxis;
pub const setNavCursorVisibleAfterMove = ImGui_SetNavCursorVisibleAfterMove;
pub const navUpdateCurrentWindowIsScrollPushableX = ImGui_NavUpdateCurrentWindowIsScrollPushableX;
pub const setNavWindow = ImGui_SetNavWindow;
pub const setNavID = ImGui_SetNavID;
pub const setNavFocusScope = ImGui_SetNavFocusScope;
pub const focusItem = ImGui_FocusItem;
pub const activateItemByID = ImGui_ActivateItemByID;
pub const isNamedKey = ImGui_IsNamedKey;
pub const isNamedKeyOrMod = ImGui_IsNamedKeyOrMod;
pub const isLegacyKey = ImGui_IsLegacyKey;
pub const isKeyboardKey = ImGui_IsKeyboardKey;
pub const isGamepadKey = ImGui_IsGamepadKey;
pub const isMouseKey = ImGui_IsMouseKey;
pub const isAliasKey = ImGui_IsAliasKey;
pub const isLRModKey = ImGui_IsLRModKey;
pub const fixupKeyChord = ImGui_FixupKeyChord;
pub const convertSingleModFlagToKey = ImGui_ConvertSingleModFlagToKey;
pub const getKeyDataImGuiContextPtr = ImGui_GetKeyDataImGuiContextPtr;
pub const getKeyData = ImGui_GetKeyData;
pub const getKeyChordName = ImGui_GetKeyChordName;
pub const mouseButtonToKey = ImGui_MouseButtonToKey;
pub const isMouseDragPastThreshold = ImGui_IsMouseDragPastThreshold;
pub const isMouseDragPastThresholdEx = ImGui_IsMouseDragPastThresholdEx;
pub const getKeyMagnitude2d = ImGui_GetKeyMagnitude2d;
pub const getNavTweakPressedAmount = ImGui_GetNavTweakPressedAmount;
pub const calcTypematicRepeatAmount = ImGui_CalcTypematicRepeatAmount;
pub const getTypematicRepeatRate = ImGui_GetTypematicRepeatRate;
pub const teleportMousePos = ImGui_TeleportMousePos;
pub const setActiveIdUsingAllKeyboardKeys = ImGui_SetActiveIdUsingAllKeyboardKeys;
pub const isActiveIdUsingNavDir = ImGui_IsActiveIdUsingNavDir;
pub const getKeyOwner = ImGui_GetKeyOwner;
pub const setKeyOwner = ImGui_SetKeyOwner;
pub const setKeyOwnersForKeyChord = ImGui_SetKeyOwnersForKeyChord;
pub const setItemKeyOwnerImGuiInputFlags = ImGui_SetItemKeyOwnerImGuiInputFlags;
pub const testKeyOwner = ImGui_TestKeyOwner;
pub const getKeyOwnerData = ImGui_GetKeyOwnerData;
pub const isKeyDownID = ImGui_IsKeyDownID;
pub const isKeyPressedImGuiInputFlags = ImGui_IsKeyPressedImGuiInputFlags;
pub const isKeyPressedImGuiInputFlagsEx = ImGui_IsKeyPressedImGuiInputFlagsEx;
pub const isKeyReleasedID = ImGui_IsKeyReleasedID;
pub const isKeyChordPressedImGuiInputFlags = ImGui_IsKeyChordPressedImGuiInputFlags;
pub const isKeyChordPressedImGuiInputFlagsEx = ImGui_IsKeyChordPressedImGuiInputFlagsEx;
pub const isMouseDownID = ImGui_IsMouseDownID;
pub const isMouseClickedImGuiInputFlags = ImGui_IsMouseClickedImGuiInputFlags;
pub const isMouseClickedImGuiInputFlagsEx = ImGui_IsMouseClickedImGuiInputFlagsEx;
pub const isMouseReleasedID = ImGui_IsMouseReleasedID;
pub const isMouseDoubleClickedID = ImGui_IsMouseDoubleClickedID;
pub const shortcutID = ImGui_ShortcutID;
pub const setShortcutRouting = ImGui_SetShortcutRouting;
pub const testShortcutRouting = ImGui_TestShortcutRouting;
pub const getShortcutRoutingData = ImGui_GetShortcutRoutingData;
pub const dockContextInitialize = ImGui_DockContextInitialize;
pub const dockContextShutdown = ImGui_DockContextShutdown;
pub const dockContextClearNodes = ImGui_DockContextClearNodes;
pub const dockContextRebuildNodes = ImGui_DockContextRebuildNodes;
pub const dockContextNewFrameUpdateUndocking = ImGui_DockContextNewFrameUpdateUndocking;
pub const dockContextNewFrameUpdateDocking = ImGui_DockContextNewFrameUpdateDocking;
pub const dockContextEndFrame = ImGui_DockContextEndFrame;
pub const dockContextGenNodeID = ImGui_DockContextGenNodeID;
pub const dockContextQueueDock = ImGui_DockContextQueueDock;
pub const dockContextQueueUndockWindow = ImGui_DockContextQueueUndockWindow;
pub const dockContextQueueUndockNode = ImGui_DockContextQueueUndockNode;
pub const dockContextProcessUndockWindow = ImGui_DockContextProcessUndockWindow;
pub const dockContextProcessUndockWindowEx = ImGui_DockContextProcessUndockWindowEx;
pub const dockContextProcessUndockNode = ImGui_DockContextProcessUndockNode;
pub const dockContextCalcDropPosForDocking = ImGui_DockContextCalcDropPosForDocking;
pub const dockContextFindNodeByID = ImGui_DockContextFindNodeByID;
pub const dockNodeWindowMenuHandlerDefault = ImGui_DockNodeWindowMenuHandler_Default;
pub const dockNodeBeginAmendTabBar = ImGui_DockNodeBeginAmendTabBar;
pub const dockNodeEndAmendTabBar = ImGui_DockNodeEndAmendTabBar;
pub const dockNodeGetRootNode = ImGui_DockNodeGetRootNode;
pub const dockNodeIsInHierarchyOf = ImGui_DockNodeIsInHierarchyOf;
pub const dockNodeGetDepth = ImGui_DockNodeGetDepth;
pub const dockNodeGetWindowMenuButtonId = ImGui_DockNodeGetWindowMenuButtonId;
pub const getWindowDockNode = ImGui_GetWindowDockNode;
pub const getWindowAlwaysWantOwnTabBar = ImGui_GetWindowAlwaysWantOwnTabBar;
pub const beginDocked = ImGui_BeginDocked;
pub const beginDockableDragDropSource = ImGui_BeginDockableDragDropSource;
pub const beginDockableDragDropTarget = ImGui_BeginDockableDragDropTarget;
pub const setWindowDock = ImGui_SetWindowDock;
pub const dockBuilderDockWindow = ImGui_DockBuilderDockWindow;
pub const dockBuilderGetNode = ImGui_DockBuilderGetNode;
pub const dockBuilderGetCentralNode = ImGui_DockBuilderGetCentralNode;
pub const dockBuilderAddNode = ImGui_DockBuilderAddNode;
pub const dockBuilderAddNodeEx = ImGui_DockBuilderAddNodeEx;
pub const dockBuilderRemoveNode = ImGui_DockBuilderRemoveNode;
pub const dockBuilderRemoveNodeDockedWindows = ImGui_DockBuilderRemoveNodeDockedWindows;
pub const dockBuilderRemoveNodeDockedWindowsEx = ImGui_DockBuilderRemoveNodeDockedWindowsEx;
pub const dockBuilderRemoveNodeChildNodes = ImGui_DockBuilderRemoveNodeChildNodes;
pub const dockBuilderSetNodePos = ImGui_DockBuilderSetNodePos;
pub const dockBuilderSetNodeSize = ImGui_DockBuilderSetNodeSize;
pub const dockBuilderSplitNode = ImGui_DockBuilderSplitNode;
pub const dockBuilderCopyDockSpace = ImGui_DockBuilderCopyDockSpace;
pub const dockBuilderCopyNode = ImGui_DockBuilderCopyNode;
pub const dockBuilderCopyWindowSettings = ImGui_DockBuilderCopyWindowSettings;
pub const dockBuilderFinish = ImGui_DockBuilderFinish;
pub const pushFocusScope = ImGui_PushFocusScope;
pub const popFocusScope = ImGui_PopFocusScope;
pub const getCurrentFocusScope = ImGui_GetCurrentFocusScope;
pub const isDragDropActive = ImGui_IsDragDropActive;
pub const beginDragDropTargetCustom = ImGui_BeginDragDropTargetCustom;
pub const beginDragDropTargetViewport = ImGui_BeginDragDropTargetViewport;
pub const beginDragDropTargetViewportEx = ImGui_BeginDragDropTargetViewportEx;
pub const clearDragDrop = ImGui_ClearDragDrop;
pub const isDragDropPayloadBeingAccepted = ImGui_IsDragDropPayloadBeingAccepted;
pub const renderDragDropTargetRectForItem = ImGui_RenderDragDropTargetRectForItem;
pub const renderDragDropTargetRectEx = ImGui_RenderDragDropTargetRectEx;
pub const getTypingSelectRequest = ImGui_GetTypingSelectRequest;
pub const getTypingSelectRequestEx = ImGui_GetTypingSelectRequestEx;
pub const typingSelectFindMatch = ImGui_TypingSelectFindMatch;
pub const typingSelectFindNextSingleCharMatch = ImGui_TypingSelectFindNextSingleCharMatch;
pub const typingSelectFindBestLeadingMatch = ImGui_TypingSelectFindBestLeadingMatch;
pub const beginBoxSelect = ImGui_BeginBoxSelect;
pub const endBoxSelect = ImGui_EndBoxSelect;
pub const multiSelectItemHeader = ImGui_MultiSelectItemHeader;
pub const multiSelectItemFooter = ImGui_MultiSelectItemFooter;
pub const multiSelectAddSetAll = ImGui_MultiSelectAddSetAll;
pub const multiSelectAddSetRange = ImGui_MultiSelectAddSetRange;
pub const getBoxSelectState = ImGui_GetBoxSelectState;
pub const getMultiSelectState = ImGui_GetMultiSelectState;
pub const setWindowClipRectBeforeSetChannel = ImGui_SetWindowClipRectBeforeSetChannel;
pub const beginColumns = ImGui_BeginColumns;
pub const endColumns = ImGui_EndColumns;
pub const pushColumnClipRect = ImGui_PushColumnClipRect;
pub const pushColumnsBackground = ImGui_PushColumnsBackground;
pub const popColumnsBackground = ImGui_PopColumnsBackground;
pub const getColumnsID = ImGui_GetColumnsID;
pub const findOrCreateColumns = ImGui_FindOrCreateColumns;
pub const getColumnOffsetFromNorm = ImGui_GetColumnOffsetFromNorm;
pub const getColumnNormFromOffset = ImGui_GetColumnNormFromOffset;
pub const tableOpenContextMenu = ImGui_TableOpenContextMenu;
pub const tableOpenContextMenuEx = ImGui_TableOpenContextMenuEx;
pub const tableSetColumnWidth = ImGui_TableSetColumnWidth;
pub const tableSetColumnSortDirection = ImGui_TableSetColumnSortDirection;
pub const tableGetHoveredRow = ImGui_TableGetHoveredRow;
pub const tableGetHeaderRowHeight = ImGui_TableGetHeaderRowHeight;
pub const tableGetHeaderAngledMaxLabelWidth = ImGui_TableGetHeaderAngledMaxLabelWidth;
pub const tablePushBackgroundChannel = ImGui_TablePushBackgroundChannel;
pub const tablePopBackgroundChannel = ImGui_TablePopBackgroundChannel;
pub const tablePushColumnChannel = ImGui_TablePushColumnChannel;
pub const tablePopColumnChannel = ImGui_TablePopColumnChannel;
pub const tableAngledHeadersRowEx = ImGui_TableAngledHeadersRowEx;
pub const getCurrentTable = ImGui_GetCurrentTable;
pub const tableFindByID = ImGui_TableFindByID;
pub const beginTableWithID = ImGui_BeginTableWithID;
pub const beginTableWithIDEx = ImGui_BeginTableWithIDEx;
pub const tableBeginInitMemory = ImGui_TableBeginInitMemory;
pub const tableBeginApplyRequests = ImGui_TableBeginApplyRequests;
pub const tableSetupDrawChannels = ImGui_TableSetupDrawChannels;
pub const tableUpdateLayout = ImGui_TableUpdateLayout;
pub const tableUpdateBorders = ImGui_TableUpdateBorders;
pub const tableUpdateColumnsWeightFromWidth = ImGui_TableUpdateColumnsWeightFromWidth;
pub const tableDrawBorders = ImGui_TableDrawBorders;
pub const tableDrawDefaultContextMenu = ImGui_TableDrawDefaultContextMenu;
pub const tableBeginContextMenuPopup = ImGui_TableBeginContextMenuPopup;
pub const tableMergeDrawChannels = ImGui_TableMergeDrawChannels;
pub const tableGetInstanceData = ImGui_TableGetInstanceData;
pub const tableGetInstanceID = ImGui_TableGetInstanceID;
pub const tableSortSpecsSanitize = ImGui_TableSortSpecsSanitize;
pub const tableSortSpecsBuild = ImGui_TableSortSpecsBuild;
pub const tableGetColumnNextSortDirection = ImGui_TableGetColumnNextSortDirection;
pub const tableFixColumnSortDirection = ImGui_TableFixColumnSortDirection;
pub const tableGetColumnWidthAuto = ImGui_TableGetColumnWidthAuto;
pub const tableBeginRow = ImGui_TableBeginRow;
pub const tableEndRow = ImGui_TableEndRow;
pub const tableBeginCell = ImGui_TableBeginCell;
pub const tableEndCell = ImGui_TableEndCell;
pub const tableGetCellBgRect = ImGui_TableGetCellBgRect;
pub const tableGetColumnNameImGuiTablePtr = ImGui_TableGetColumnNameImGuiTablePtr;
pub const tableGetColumnResizeID = ImGui_TableGetColumnResizeID;
pub const tableGetColumnResizeIDEx = ImGui_TableGetColumnResizeIDEx;
pub const tableCalcMaxColumnWidth = ImGui_TableCalcMaxColumnWidth;
pub const tableSetColumnWidthAutoSingle = ImGui_TableSetColumnWidthAutoSingle;
pub const tableSetColumnWidthAutoAll = ImGui_TableSetColumnWidthAutoAll;
pub const tableRemove = ImGui_TableRemove;
pub const tableGcCompactTransientBuffers = ImGui_TableGcCompactTransientBuffers;
pub const tableGcCompactTransientBuffersImGuiTableTempDataPtr = ImGui_TableGcCompactTransientBuffersImGuiTableTempDataPtr;
pub const tableGcCompactSettings = ImGui_TableGcCompactSettings;
pub const tableLoadSettings = ImGui_TableLoadSettings;
pub const tableSaveSettings = ImGui_TableSaveSettings;
pub const tableResetSettings = ImGui_TableResetSettings;
pub const tableGetBoundSettings = ImGui_TableGetBoundSettings;
pub const tableSettingsAddSettingsHandler = ImGui_TableSettingsAddSettingsHandler;
pub const tableSettingsCreate = ImGui_TableSettingsCreate;
pub const tableSettingsFindByID = ImGui_TableSettingsFindByID;
pub const getCurrentTabBar = ImGui_GetCurrentTabBar;
pub const tabBarFindByID = ImGui_TabBarFindByID;
pub const tabBarRemove = ImGui_TabBarRemove;
pub const beginTabBarEx = ImGui_BeginTabBarEx;
pub const tabBarFindTabByID = ImGui_TabBarFindTabByID;
pub const tabBarFindTabByOrder = ImGui_TabBarFindTabByOrder;
pub const tabBarFindMostRecentlySelectedTabForActiveWindow = ImGui_TabBarFindMostRecentlySelectedTabForActiveWindow;
pub const tabBarGetCurrentTab = ImGui_TabBarGetCurrentTab;
pub const tabBarGetTabOrder = ImGui_TabBarGetTabOrder;
pub const tabBarGetTabName = ImGui_TabBarGetTabName;
pub const tabBarAddTab = ImGui_TabBarAddTab;
pub const tabBarRemoveTab = ImGui_TabBarRemoveTab;
pub const tabBarCloseTab = ImGui_TabBarCloseTab;
pub const tabBarQueueFocus = ImGui_TabBarQueueFocus;
pub const tabBarQueueFocusStr = ImGui_TabBarQueueFocusStr;
pub const tabBarQueueReorder = ImGui_TabBarQueueReorder;
pub const tabBarQueueReorderFromMousePos = ImGui_TabBarQueueReorderFromMousePos;
pub const tabBarProcessReorder = ImGui_TabBarProcessReorder;
pub const tabItemEx = ImGui_TabItemEx;
pub const tabItemSpacing = ImGui_TabItemSpacing;
pub const tabItemCalcSizeStr = ImGui_TabItemCalcSizeStr;
pub const tabItemCalcSize = ImGui_TabItemCalcSize;
pub const tabItemBackground = ImGui_TabItemBackground;
pub const tabItemLabelAndCloseButton = ImGui_TabItemLabelAndCloseButton;
pub const renderText = ImGui_RenderText;
pub const renderTextEx = ImGui_RenderTextEx;
pub const renderTextWrapped = ImGui_RenderTextWrapped;
pub const renderTextClipped = ImGui_RenderTextClipped;
pub const renderTextClippedEx = ImGui_RenderTextClippedEx;
pub const renderTextClippedWithDrawList = ImGui_RenderTextClippedWithDrawList;
pub const renderTextClippedWithDrawListEx = ImGui_RenderTextClippedWithDrawListEx;
pub const renderTextEllipsis = ImGui_RenderTextEllipsis;
pub const renderFrame = ImGui_RenderFrame;
pub const renderFrameEx = ImGui_RenderFrameEx;
pub const renderFrameBorder = ImGui_RenderFrameBorder;
pub const renderFrameBorderEx = ImGui_RenderFrameBorderEx;
pub const renderColorRectWithAlphaCheckerboard = ImGui_RenderColorRectWithAlphaCheckerboard;
pub const renderColorRectWithAlphaCheckerboardEx = ImGui_RenderColorRectWithAlphaCheckerboardEx;
pub const renderNavCursor = ImGui_RenderNavCursor;
pub const renderNavCursorEx = ImGui_RenderNavCursorEx;
pub const findRenderedTextEnd = ImGui_FindRenderedTextEnd;
pub const findRenderedTextEndEx = ImGui_FindRenderedTextEndEx;
pub const renderMouseCursor = ImGui_RenderMouseCursor;
pub const renderArrow = ImGui_RenderArrow;
pub const renderArrowEx = ImGui_RenderArrowEx;
pub const renderBullet = ImGui_RenderBullet;
pub const renderCheckMark = ImGui_RenderCheckMark;
pub const renderArrowPointingAt = ImGui_RenderArrowPointingAt;
pub const renderArrowDockMenu = ImGui_RenderArrowDockMenu;
pub const renderRectFilledRangeH = ImGui_RenderRectFilledRangeH;
pub const renderRectFilledWithHole = ImGui_RenderRectFilledWithHole;
pub const calcRoundingFlagsForRectInRect = ImGui_CalcRoundingFlagsForRectInRect;
pub const textEx = ImGui_TextEx;
pub const textExEx = ImGui_TextExEx;
pub const textAligned = ImGui_TextAligned;
pub const buttonWithFlags = ImGui_ButtonWithFlags;
pub const buttonWithFlagsEx = ImGui_ButtonWithFlagsEx;
pub const arrowButtonEx = ImGui_ArrowButtonEx;
pub const imageButtonWithFlags = ImGui_ImageButtonWithFlags;
pub const separatorEx = ImGui_SeparatorEx;
pub const separatorExEx = ImGui_SeparatorExEx;
pub const separatorTextEx = ImGui_SeparatorTextEx;
pub const checkboxFlagsImS64Ptr = ImGui_CheckboxFlagsImS64Ptr;
pub const checkboxFlagsImU64Ptr = ImGui_CheckboxFlagsImU64Ptr;
pub const closeButton = ImGui_CloseButton;
pub const collapseButton = ImGui_CollapseButton;
pub const scrollbar = ImGui_Scrollbar;
pub const scrollbarEx = ImGui_ScrollbarEx;
pub const scrollbarExEx = ImGui_ScrollbarExEx;
pub const getWindowScrollbarRect = ImGui_GetWindowScrollbarRect;
pub const getWindowScrollbarID = ImGui_GetWindowScrollbarID;
pub const getWindowResizeCornerID = ImGui_GetWindowResizeCornerID;
pub const getWindowResizeBorderID = ImGui_GetWindowResizeBorderID;
pub const buttonBehavior = ImGui_ButtonBehavior;
pub const dragBehavior = ImGui_DragBehavior;
pub const sliderBehavior = ImGui_SliderBehavior;
pub const splitterBehavior = ImGui_SplitterBehavior;
pub const splitterBehaviorEx = ImGui_SplitterBehaviorEx;
pub const treeNodeBehavior = ImGui_TreeNodeBehavior;
pub const treeNodeBehaviorEx = ImGui_TreeNodeBehaviorEx;
pub const treeNodeDrawLineToChildNode = ImGui_TreeNodeDrawLineToChildNode;
pub const treeNodeDrawLineToTreePop = ImGui_TreeNodeDrawLineToTreePop;
pub const treePushOverrideID = ImGui_TreePushOverrideID;
pub const treeNodeGetOpen = ImGui_TreeNodeGetOpen;
pub const treeNodeSetOpen = ImGui_TreeNodeSetOpen;
pub const treeNodeUpdateNextOpen = ImGui_TreeNodeUpdateNextOpen;
pub const dataTypeGetInfo = ImGui_DataTypeGetInfo;
pub const dataTypeFormatString = ImGui_DataTypeFormatString;
pub const dataTypeApplyOp = ImGui_DataTypeApplyOp;
pub const dataTypeApplyFromText = ImGui_DataTypeApplyFromText;
pub const dataTypeApplyFromTextEx = ImGui_DataTypeApplyFromTextEx;
pub const dataTypeCompare = ImGui_DataTypeCompare;
pub const dataTypeClamp = ImGui_DataTypeClamp;
pub const dataTypeIsZero = ImGui_DataTypeIsZero;
pub const inputTextWithHintAndSize = ImGui_InputTextWithHintAndSize;
pub const inputTextWithHintAndSizeEx = ImGui_InputTextWithHintAndSizeEx;
pub const inputTextDeactivateHook = ImGui_InputTextDeactivateHook;
pub const tempInputText = ImGui_TempInputText;
pub const tempInputScalar = ImGui_TempInputScalar;
pub const tempInputScalarEx = ImGui_TempInputScalarEx;
pub const tempInputIsActive = ImGui_TempInputIsActive;
pub const getInputTextState = ImGui_GetInputTextState;
pub const setNextItemRefVal = ImGui_SetNextItemRefVal;
pub const isItemActiveAsInputText = ImGui_IsItemActiveAsInputText;
pub const colorTooltip = ImGui_ColorTooltip;
pub const colorEditOptionsPopup = ImGui_ColorEditOptionsPopup;
pub const colorPickerOptionsPopup = ImGui_ColorPickerOptionsPopup;
pub const plotEx = ImGui_PlotEx;
pub const shadeVertsLinearColorGradientKeepAlpha = ImGui_ShadeVertsLinearColorGradientKeepAlpha;
pub const shadeVertsLinearUV = ImGui_ShadeVertsLinearUV;
pub const shadeVertsTransformPos = ImGui_ShadeVertsTransformPos;
pub const gcCompactTransientMiscBuffers = ImGui_GcCompactTransientMiscBuffers;
pub const gcCompactTransientWindowBuffers = ImGui_GcCompactTransientWindowBuffers;
pub const gcAwakeTransientWindowBuffers = ImGui_GcAwakeTransientWindowBuffers;
pub const errorLog = ImGui_ErrorLog;
pub const errorRecoveryStoreState = ImGui_ErrorRecoveryStoreState;
pub const errorRecoveryTryToRecoverState = ImGui_ErrorRecoveryTryToRecoverState;
pub const errorRecoveryTryToRecoverWindowState = ImGui_ErrorRecoveryTryToRecoverWindowState;
pub const errorCheckUsingSetCursorPosToExtendParentBoundaries = ImGui_ErrorCheckUsingSetCursorPosToExtendParentBoundaries;
pub const errorCheckEndFrameFinalizeErrorTooltip = ImGui_ErrorCheckEndFrameFinalizeErrorTooltip;
pub const beginErrorTooltip = ImGui_BeginErrorTooltip;
pub const endErrorTooltip = ImGui_EndErrorTooltip;
pub const debugAllocHook = ImGui_DebugAllocHook;
pub const debugDrawCursorPos = ImGui_DebugDrawCursorPos;
pub const debugDrawCursorPosEx = ImGui_DebugDrawCursorPosEx;
pub const debugDrawLineExtents = ImGui_DebugDrawLineExtents;
pub const debugDrawLineExtentsEx = ImGui_DebugDrawLineExtentsEx;
pub const debugDrawItemRect = ImGui_DebugDrawItemRect;
pub const debugDrawItemRectEx = ImGui_DebugDrawItemRectEx;
pub const debugTextUnformattedWithLocateItem = ImGui_DebugTextUnformattedWithLocateItem;
pub const debugLocateItem = ImGui_DebugLocateItem;
pub const debugLocateItemOnHover = ImGui_DebugLocateItemOnHover;
pub const debugLocateItemResolveWithLastItem = ImGui_DebugLocateItemResolveWithLastItem;
pub const debugBreakClearData = ImGui_DebugBreakClearData;
pub const debugBreakButton = ImGui_DebugBreakButton;
pub const debugBreakButtonTooltip = ImGui_DebugBreakButtonTooltip;
pub const showFontAtlas = ImGui_ShowFontAtlas;
pub const debugHookIdInfo = ImGui_DebugHookIdInfo;
pub const debugNodeColumns = ImGui_DebugNodeColumns;
pub const debugNodeDockNode = ImGui_DebugNodeDockNode;
pub const debugNodeDrawList = ImGui_DebugNodeDrawList;
pub const debugNodeDrawCmdShowMeshAndBoundingBox = ImGui_DebugNodeDrawCmdShowMeshAndBoundingBox;
pub const debugNodeFont = ImGui_DebugNodeFont;
pub const debugNodeFontGlyphesForSrcMask = ImGui_DebugNodeFontGlyphesForSrcMask;
pub const debugNodeFontGlyph = ImGui_DebugNodeFontGlyph;
pub const debugNodeTexture = ImGui_DebugNodeTexture;
pub const debugNodeTextureEx = ImGui_DebugNodeTextureEx;
pub const debugNodeStorage = ImGui_DebugNodeStorage;
pub const debugNodeTabBar = ImGui_DebugNodeTabBar;
pub const debugNodeTable = ImGui_DebugNodeTable;
pub const debugNodeTableSettings = ImGui_DebugNodeTableSettings;
pub const debugNodeInputTextState = ImGui_DebugNodeInputTextState;
pub const debugNodeTypingSelectState = ImGui_DebugNodeTypingSelectState;
pub const debugNodeMultiSelectState = ImGui_DebugNodeMultiSelectState;
pub const debugNodeWindow = ImGui_DebugNodeWindow;
pub const debugNodeWindowSettings = ImGui_DebugNodeWindowSettings;
pub const debugNodeWindowsList = ImGui_DebugNodeWindowsList;
pub const debugNodeWindowsListByBeginStackParent = ImGui_DebugNodeWindowsListByBeginStackParent;
pub const debugNodeViewport = ImGui_DebugNodeViewport;
pub const debugNodePlatformMonitor = ImGui_DebugNodePlatformMonitor;
pub const debugRenderKeyboardPreview = ImGui_DebugRenderKeyboardPreview;
pub const debugRenderViewportThumbnail = ImGui_DebugRenderViewportThumbnail;
pub const fontAtlasGetFontLoaderForStbTruetype = cImFontAtlasGetFontLoaderForStbTruetype;
pub const fontAtlasRectIdGetIndex = cImFontAtlasRectId_GetIndex;
pub const fontAtlasRectIdGetGeneration = cImFontAtlasRectId_GetGeneration;
pub const fontAtlasRectIdMake = cImFontAtlasRectId_Make;
pub const fontAtlasBuildInit = cImFontAtlasBuildInit;
pub const fontAtlasBuildDestroy = cImFontAtlasBuildDestroy;
pub const fontAtlasBuildMain = cImFontAtlasBuildMain;
pub const fontAtlasBuildSetupFontLoader = cImFontAtlasBuildSetupFontLoader;
pub const fontAtlasBuildNotifySetFont = cImFontAtlasBuildNotifySetFont;
pub const fontAtlasBuildUpdatePointers = cImFontAtlasBuildUpdatePointers;
pub const fontAtlasBuildRenderBitmapFromString = cImFontAtlasBuildRenderBitmapFromString;
pub const fontAtlasBuildClear = cImFontAtlasBuildClear;
pub const fontAtlasTextureAdd = cImFontAtlasTextureAdd;
pub const fontAtlasTextureMakeSpace = cImFontAtlasTextureMakeSpace;
pub const fontAtlasTextureRepack = cImFontAtlasTextureRepack;
pub const fontAtlasTextureGrow = cImFontAtlasTextureGrow;
pub const fontAtlasTextureGrowEx = cImFontAtlasTextureGrowEx;
pub const fontAtlasTextureCompact = cImFontAtlasTextureCompact;
pub const fontAtlasTextureGetSizeEstimate = cImFontAtlasTextureGetSizeEstimate;
pub const fontAtlasBuildSetupFontSpecialGlyphs = cImFontAtlasBuildSetupFontSpecialGlyphs;
pub const fontAtlasBuildLegacyPreloadAllGlyphRanges = cImFontAtlasBuildLegacyPreloadAllGlyphRanges;
pub const fontAtlasBuildGetOversampleFactors = cImFontAtlasBuildGetOversampleFactors;
pub const fontAtlasBuildDiscardBakes = cImFontAtlasBuildDiscardBakes;
pub const fontAtlasFontSourceInit = cImFontAtlasFontSourceInit;
pub const fontAtlasFontSourceAddToFont = cImFontAtlasFontSourceAddToFont;
pub const fontAtlasFontDestroySourceData = cImFontAtlasFontDestroySourceData;
pub const fontAtlasFontInitOutput = cImFontAtlasFontInitOutput;
pub const fontAtlasFontDestroyOutput = cImFontAtlasFontDestroyOutput;
pub const fontAtlasFontDiscardBakes = cImFontAtlasFontDiscardBakes;
pub const fontAtlasBakedGetId = cImFontAtlasBakedGetId;
pub const fontAtlasBakedGetOrAdd = cImFontAtlasBakedGetOrAdd;
pub const fontAtlasBakedGetClosestMatch = cImFontAtlasBakedGetClosestMatch;
pub const fontAtlasBakedAdd = cImFontAtlasBakedAdd;
pub const fontAtlasBakedDiscard = cImFontAtlasBakedDiscard;
pub const fontAtlasBakedAddFontGlyph = cImFontAtlasBakedAddFontGlyph;
pub const fontAtlasBakedAddFontGlyphAdvancedX = cImFontAtlasBakedAddFontGlyphAdvancedX;
pub const fontAtlasBakedDiscardFontGlyph = cImFontAtlasBakedDiscardFontGlyph;
pub const fontAtlasBakedSetFontGlyphBitmap = cImFontAtlasBakedSetFontGlyphBitmap;
pub const fontAtlasPackInit = cImFontAtlasPackInit;
pub const fontAtlasPackAddRect = cImFontAtlasPackAddRect;
pub const fontAtlasPackAddRectEx = cImFontAtlasPackAddRectEx;
pub const fontAtlasPackGetRect = cImFontAtlasPackGetRect;
pub const fontAtlasPackGetRectSafe = cImFontAtlasPackGetRectSafe;
pub const fontAtlasPackDiscardRect = cImFontAtlasPackDiscardRect;
pub const fontAtlasUpdateNewFrame = cImFontAtlasUpdateNewFrame;
pub const fontAtlasAddDrawListSharedData = cImFontAtlasAddDrawListSharedData;
pub const fontAtlasRemoveDrawListSharedData = cImFontAtlasRemoveDrawListSharedData;
pub const fontAtlasUpdateDrawListsTextures = cImFontAtlasUpdateDrawListsTextures;
pub const fontAtlasUpdateDrawListsSharedData = cImFontAtlasUpdateDrawListsSharedData;
pub const fontAtlasTextureBlockConvert = cImFontAtlasTextureBlockConvert;
pub const fontAtlasTextureBlockPostProcess = cImFontAtlasTextureBlockPostProcess;
pub const fontAtlasTextureBlockPostProcessMultiply = cImFontAtlasTextureBlockPostProcessMultiply;
pub const fontAtlasTextureBlockFill = cImFontAtlasTextureBlockFill;
pub const fontAtlasTextureBlockCopy = cImFontAtlasTextureBlockCopy;
pub const fontAtlasTextureBlockQueueUpload = cImFontAtlasTextureBlockQueueUpload;
pub const textureDataGetFormatBytesPerPixel = cImTextureDataGetFormatBytesPerPixel;
pub const textureDataGetStatusName = cImTextureDataGetStatusName;
pub const textureDataGetFormatName = cImTextureDataGetFormatName;
pub const fontAtlasDebugLogTextureRequests = cImFontAtlasDebugLogTextureRequests;
pub const fontAtlasGetMouseCursorTexData = cImFontAtlasGetMouseCursorTexData;
pub const guiTestEngineHookItemAdd = cImGuiTestEngineHook_ItemAdd;
pub const guiTestEngineHookItemInfo = cImGuiTestEngineHook_ItemInfo;
pub const guiTestEngineHookLog = cImGuiTestEngineHook_Log;
pub const guiTestEngineFindItemDebugLabel = cImGuiTestEngine_FindItemDebugLabel;
pub const DataTypePrivate = enum(c_int) {
};
pub const ItemFlagsPrivate = enum(c_int) {
    item_flags_default_ = 16,
};
pub const ItemStatusFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const HoveredFlagsPrivate = enum(c_int) {
    hovered_flags_delay_mask_ = 245760,
};
pub const InputTextFlagsPrivate = enum(c_int) {
    input_text_flags_multiline = 67108864,
    input_text_flags_merged_item = 134217728,
    input_text_flags_localize_decimal_point = 268435456,
};
pub const ButtonFlagsPrivate = enum(c_int) {
    button_flags_pressed_on_mask_ = 1008,
    button_flags_pressed_on_default_ = 32,
};
pub const ComboFlagsPrivate = enum(c_int) {
};
pub const SliderFlagsPrivate = enum(c_int) {
};
pub const SelectableFlagsPrivate = enum(c_int) {
};
pub const TreeNodeFlagsPrivate = enum(c_int) {
    tree_node_flags_open_on_mask_ = 192,
    tree_node_flags_draw_lines_mask_ = 1835008,
};
pub const SeparatorFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const FocusRequestFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const TextFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const TooltipFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const LayoutType = enum(c_int) {
};
pub const LogFlags = packed struct(c_int) {
    __padding0: u3 = 0,
    output_mask_: bool = false,
    __padding1: u28 = 0,
};
pub const Axis = enum(c_int) {
};
pub const PlotType = enum(c_int) {
};
pub const WindowRefreshFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const WindowBgClickFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const NextWindowDataFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const NextItemDataFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const PopupPositionPolicy = enum(c_int) {
};
pub const InputEventType = enum(c_int) {
    anon0 = 0,
    anon1 = 1,
    anon2 = 2,
    anon3 = 3,
    anon4 = 4,
    anon5 = 5,
    anon6 = 6,
    anon7 = 7,
    const count = 8;
};
pub const InputSource = enum(c_int) {
    anon0 = 0,
    anon1 = 1,
    anon2 = 2,
    anon3 = 3,
    const count = 4;
};
pub const InputFlagsPrivate = enum(c_int) {
    input_flags_cond_default_ = 12582912,
    input_flags_repeat_rate_mask_ = 14,
    input_flags_repeat_until_mask_ = 240,
    input_flags_repeat_mask_ = 255,
    input_flags_route_type_mask_ = 15360,
    input_flags_route_options_mask_ = 245760,
    input_flags_supported_by_is_mouse_clicked = 1,
    input_flags_supported_by_shortcut = 261375,
    input_flags_supported_by_set_next_item_shortcut = 523519,
    input_flags_supported_by_set_key_owner = 3145728,
    input_flags_supported_by_set_item_key_owner = 15728640,
};
pub const ActivateFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const ScrollFlags = packed struct(c_int) {
    __padding0: u4 = 0,
    mask_x_: bool = false,
    mask_y_: bool = false,
    __padding1: u26 = 0,
};
pub const NavRenderCursorFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const NavMoveFlags = packed struct(c_int) {
    __padding0: u3 = 0,
    wrap_mask_: bool = false,
    __padding1: u28 = 0,
};
pub const NavLayer = enum(c_int) {
    anon0 = 0,
    anon1 = 1,
    const count = 2;
};
pub const TypingSelectFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const OldColumnFlags = packed struct(c_int) {
    __padding0: u32 = 0,
};
pub const DockNodeFlagsPrivate = enum(c_int) {
    dock_node_flags_dock_space = 1024,
    dock_node_flags_central_node = 2048,
    dock_node_flags_no_tab_bar = 4096,
    dock_node_flags_hidden_tab_bar = 8192,
    dock_node_flags_no_window_menu_button = 16384,
    dock_node_flags_no_close_button = 32768,
    dock_node_flags_no_resize_x = 65536,
    dock_node_flags_no_resize_y = 131072,
    dock_node_flags_docked_windows_in_focus_route = 262144,
    dock_node_flags_shared_flags_inherit_mask_ = -1,
    dock_node_flags_no_resize_flags_mask_ = 196640,
    dock_node_flags_local_flags_transfer_mask_ = 260208,
    dock_node_flags_saved_flags_mask_ = 261152,
};
pub const DataAuthority = enum(c_int) {
};
pub const DockNodeState = enum(c_int) {
};
pub const WindowDockStyleCol = enum(c_int) {
    anon0 = 0,
    anon1 = 1,
    anon2 = 2,
    anon3 = 3,
    anon4 = 4,
    anon5 = 5,
    anon6 = 6,
    anon7 = 7,
    anon8 = 8,
    const count = 9;
};
pub const LocKey = enum(c_int) {
    anon0 = 0,
    anon1 = 1,
    anon2 = 2,
    anon3 = 3,
    anon4 = 4,
    anon5 = 5,
    anon6 = 6,
    anon7 = 7,
    anon8 = 8,
    anon9 = 9,
    anon10 = 10,
    anon11 = 11,
    anon12 = 12,
    const count = 13;
};
pub const DebugLogFlags = packed struct(c_int) {
    __padding0: u11 = 0,
    event_mask_: bool = false,
    __padding1: u20 = 0,
};
pub const ContextHookType = enum(c_int) {
    pending_removal_ = 7,
};
pub const TabBarFlagsPrivate = enum(c_int) {
};
pub const TabItemFlagsPrivate = enum(c_int) {
    tab_item_flags_section_mask_ = 192,
};
pub const VectorImFontBakedPtr = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c][*c]FontBaked,
};
pub const VectorImFontAtlasPtr = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c][*c]FontAtlas,
};
pub const DockRequest = opaque {};
pub const DockNodeSettings = opaque {};
pub const InputTextDeactivateData = opaque {};
pub const TableColumnsSettings = opaque {};
pub const Vec1 = extern struct {
    x: f32,
};
pub const Vec2i = extern struct {
    x: c_int,
    y: c_int,
};
pub const Vec2ih = extern struct {
    x: c_short,
    y: c_short,
};
pub const Rect = extern struct {
    min: Vec2,
    max: Vec2,
    pub const getCenter = ImRect_GetCenter;
    pub const getSize = ImRect_GetSize;
    pub const getWidth = ImRect_GetWidth;
    pub const getHeight = ImRect_GetHeight;
    pub const getArea = ImRect_GetArea;
    pub const getTL = ImRect_GetTL;
    pub const getTR = ImRect_GetTR;
    pub const getBL = ImRect_GetBL;
    pub const getBR = ImRect_GetBR;
    pub const contains = ImRect_Contains;
    pub const containsImRect = ImRect_ContainsImRect;
    pub const containsWithPad = ImRect_ContainsWithPad;
    pub const overlaps = ImRect_Overlaps;
    pub const add = ImRect_Add;
    pub const addImRect = ImRect_AddImRect;
    pub const expand = ImRect_Expand;
    pub const expandImVec2 = ImRect_ExpandImVec2;
    pub const translate = ImRect_Translate;
    pub const translateX = ImRect_TranslateX;
    pub const translateY = ImRect_TranslateY;
    pub const clipWith = ImRect_ClipWith;
    pub const clipWithFull = ImRect_ClipWithFull;
    pub const floor = ImRect_Floor;
    pub const isInverted = ImRect_IsInverted;
    pub const toVec4 = ImRect_ToVec4;
};
pub const BitVector = extern struct {
    storage: VectorImU32,
    pub const create = ImBitVector_Create;
    pub const clear = ImBitVector_Clear;
    pub const testBit = ImBitVector_TestBit;
    pub const setBit = ImBitVector_SetBit;
    pub const clearBit = ImBitVector_ClearBit;
};
pub const SpanImGuiTableColumn = extern struct {
    data: ?*TableColumn,
    data_end: ?*TableColumn,
};
pub const SpanImGuiTableColumnIdx = extern struct {
    data: [*c]TableColumnIdx,
    data_end: [*c]TableColumnIdx,
};
pub const SpanImGuiTableCellData = extern struct {
    data: [*c]TableCellData,
    data_end: [*c]TableCellData,
};
pub const StableVectorImFontBaked32 = extern struct {
    size: c_int = 0,
    capacity: c_int = 0,
    blocks: VectorImFontBakedPtr,
    pub const clear = ImStableVector_ImFontBaked_32_clear;
    pub const resize = ImStableVector_ImFontBaked_32_resize;
    pub const reserve = ImStableVector_ImFontBaked_32_reserve;
};
pub const DrawDataBuilder = extern struct {
    layers: [2][*c]VectorImDrawListPtr,
    layer_data1: VectorImDrawListPtr,
};
pub const FontStackData = extern struct {
    font: [*c]Font,
    font_size_before_scaling: f32,
    font_size_after_scaling: f32,
};
pub const VectorImFontStackData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]FontStackData,
};
pub const StyleVarInfo = opaque {};
pub const ColorMod = extern struct {
    col: Col,
    backup_value: Vec4,
};
pub const StyleMod = extern struct {
    var_idx: StyleVar,
    data: anonymoustype2,
};
pub const anonymoustype2 = extern union {
    backup_int: [2]c_int,
    backup_float: [2]f32,
};
pub const DataTypeStorage = extern struct {
    data: [8]U8,
};
pub const DataTypeInfo = extern struct {
    size: usize,
    name: [*c]const u8,
    print_fmt: [*c]const u8,
    scan_fmt: [*c]const u8,
};
pub const ChunkStreamImGuiTableSettings = extern struct {
    buf: Vectorchar,
};
pub const ChunkStreamImGuiWindowSettings = extern struct {
    buf: Vectorchar,
};
pub const Vectorunsignedchar = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]u8,
};
pub const VectorImGuiWindowStackData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]WindowStackData,
};
pub const VectorImGuiWindowPtr = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]?*Window,
};
pub const VectorImGuiViewportPPtr = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c][*c]ViewportP,
};
pub const VectorImGuiTreeNodeStackData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]TreeNodeStackData,
};
pub const VectorImGuiTableTempData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]TableTempData,
};
pub const VectorImGuiTableInstanceData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]TableInstanceData,
};
pub const VectorImGuiTableHeaderData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]TableHeaderData,
};
pub const VectorImGuiTableColumnSortSpecs = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]TableColumnSortSpecs,
};
pub const VectorImGuiTable = extern struct {
    size: c_int,
    capacity: c_int,
    data: ?*Table,
};
pub const VectorImGuiTabItem = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]TabItem,
};
pub const VectorImGuiTabBar = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]TabBar,
};
pub const VectorImGuiStyleMod = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]StyleMod,
};
pub const VectorImGuiStackLevelInfo = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]StackLevelInfo,
};
pub const VectorImGuiShrinkWidthItem = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]ShrinkWidthItem,
};
pub const VectorImGuiSettingsHandler = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]SettingsHandler,
};
pub const VectorImGuiPtrOrIndex = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]PtrOrIndex,
};
pub const VectorImGuiPopupData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]PopupData,
};
pub const VectorImGuiOldColumns = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]OldColumns,
};
pub const VectorImGuiOldColumnData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]OldColumnData,
};
pub const VectorImGuiMultiSelectTempData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]MultiSelectTempData,
};
pub const VectorImGuiMultiSelectState = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]MultiSelectState,
};
pub const VectorImGuiListClipperRange = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]ListClipperRange,
};
pub const VectorImGuiListClipperData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]ListClipperData,
};
pub const VectorImGuiKeyRoutingData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]KeyRoutingData,
};
pub const VectorImGuiItemFlags = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]ItemFlags,
};
pub const VectorImGuiInputEvent = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]InputEvent,
};
pub const VectorImGuiID = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]ID,
};
pub const VectorImGuiGroupData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]GroupData,
};
pub const VectorImGuiFocusScopeData = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]FocusScopeData,
};
pub const VectorImGuiDockRequest = extern struct {
    size: c_int,
    capacity: c_int,
    data: ?*DockRequest,
};
pub const VectorImGuiDockNodeSettings = extern struct {
    size: c_int,
    capacity: c_int,
    data: ?*DockNodeSettings,
};
pub const VectorImGuiContextHook = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]ContextHook,
};
pub const VectorImGuiColorMod = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]ColorMod,
};
pub const VectorconstcharPtr = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c][*c]const u8,
};
pub const Vectorint = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]c_int,
};
pub const PoolImGuiMultiSelectState = extern struct {
    buf: VectorImGuiMultiSelectState,
    map: Storage,
    free_idx: PoolIdx,
    alive_count: PoolIdx,
};
pub const PoolImGuiTabBar = extern struct {
    buf: VectorImGuiTabBar,
    map: Storage,
    free_idx: PoolIdx,
    alive_count: PoolIdx,
};
pub const PoolImGuiTable = extern struct {
    buf: VectorImGuiTable,
    map: Storage,
    free_idx: PoolIdx,
    alive_count: PoolIdx,
};
pub const TextIndex = extern struct {
    offsets: Vectorint,
    end_offset: c_int = 0,
    pub const clear = ImGuiTextIndex_clear;
    pub const size = ImGuiTextIndex_size;
    pub const getLineBegin = ImGuiTextIndex_get_line_begin;
    pub const getLineEnd = ImGuiTextIndex_get_line_end;
    pub const append = ImGuiTextIndex_append;
};
pub const ComboPreviewData = extern struct {
    preview_rect: Rect,
    backup_cursor_pos: Vec2,
    backup_cursor_max_pos: Vec2,
    backup_cursor_pos_prev_line: Vec2,
    backup_prev_line_text_base_offset: f32,
    backup_layout: LayoutType,
};
pub const GroupData = extern struct {
    window_id: ID,
    backup_cursor_pos: Vec2,
    backup_cursor_max_pos: Vec2,
    backup_cursor_pos_prev_line: Vec2,
    backup_indent: Vec1,
    backup_group_offset: Vec1,
    backup_curr_line_size: Vec2,
    backup_curr_line_text_base_offset: f32,
    backup_active_id_is_alive: ID,
    backup_active_id_has_been_edited_this_frame: bool,
    backup_deactivated_id_is_alive: bool,
    backup_hovered_id_is_alive: bool,
    backup_is_same_line: bool,
    emit_item: bool,
};
pub const MenuColumns = extern struct {
    total_width: U32,
    next_total_width: U32,
    spacing: U16,
    offset_icon: U16,
    offset_label: U16,
    offset_shortcut: U16,
    offset_mark: U16,
    widths: [4]U16,
    pub const update = ImGuiMenuColumns_Update;
    pub const declColumns = ImGuiMenuColumns_DeclColumns;
    pub const calcNextTotalWidth = ImGuiMenuColumns_CalcNextTotalWidth;
};
pub const InputTextDeactivatedState = extern struct {
    id: ID,
    text_a: Vectorchar,
    pub const clearFreeMemory = ImGuiInputTextDeactivatedState_ClearFreeMemory;
};
pub const StbSTBTexteditState = opaque {};
pub const InputTextState = extern struct {
    ctx: ?*Context,
    stb: ?*anyopaque,
    flags: InputTextFlags,
    id: ID,
    text_len: c_int,
    text_src: [*c]const u8,
    text_a: Vectorchar,
    text_to_revert_to: Vectorchar,
    callback_text_backup: Vectorchar,
    buf_capacity: c_int,
    scroll: Vec2,
    line_count: c_int,
    wrap_width: f32,
    cursor_anim: f32,
    cursor_follow: bool,
    cursor_center_y: bool,
    selected_all_mouse_lock: bool,
    edited: bool,
    want_reload_user_buf: bool,
    last_move_direction_lr: S8,
    reload_selection_start: c_int,
    reload_selection_end: c_int,
    pub const clearText = ImGuiInputTextState_ClearText;
    pub const clearFreeMemory = ImGuiInputTextState_ClearFreeMemory;
    pub const onKeyPressed = ImGuiInputTextState_OnKeyPressed;
    pub const onCharPressed = ImGuiInputTextState_OnCharPressed;
    pub const getPreferredOffsetX = ImGuiInputTextState_GetPreferredOffsetX;
    pub const cursorAnimReset = ImGuiInputTextState_CursorAnimReset;
    pub const cursorClamp = ImGuiInputTextState_CursorClamp;
    pub const hasSelection = ImGuiInputTextState_HasSelection;
    pub const clearSelection = ImGuiInputTextState_ClearSelection;
    pub const getCursorPos = ImGuiInputTextState_GetCursorPos;
    pub const getSelectionStart = ImGuiInputTextState_GetSelectionStart;
    pub const getSelectionEnd = ImGuiInputTextState_GetSelectionEnd;
    pub const selectAll = ImGuiInputTextState_SelectAll;
    pub const reloadUserBufAndSelectAll = ImGuiInputTextState_ReloadUserBufAndSelectAll;
    pub const reloadUserBufAndKeepSelection = ImGuiInputTextState_ReloadUserBufAndKeepSelection;
    pub const reloadUserBufAndMoveToEnd = ImGuiInputTextState_ReloadUserBufAndMoveToEnd;
};
pub const NextWindowData = extern struct {
    has_flags: NextWindowDataFlags,
    pos_cond: Cond,
    size_cond: Cond,
    collapsed_cond: Cond,
    dock_cond: Cond,
    pos_val: Vec2,
    pos_pivot_val: Vec2,
    size_val: Vec2,
    content_size_val: Vec2,
    scroll_val: Vec2,
    window_flags: WindowFlags,
    child_flags: ChildFlags,
    pos_undock: bool,
    collapsed_val: bool,
    size_constraint_rect: Rect,
    size_callback: SizeCallback,
    size_callback_user_data: ?*anyopaque,
    bg_alpha_val: f32,
    viewport_id: ID,
    dock_id: ID,
    window_class: WindowClass,
    menu_bar_offset_min_val: Vec2,
    refresh_flags_val: WindowRefreshFlags,
    pub const clearFlags = ImGuiNextWindowData_ClearFlags;
};
pub const NextItemData = extern struct {
    has_flags: NextItemDataFlags,
    item_flags: ItemFlags,
    focus_scope_id: ID,
    selection_user_data: SelectionUserData,
    width: f32,
    shortcut: KeyChord,
    shortcut_flags: InputFlags,
    open_val: bool,
    open_cond: U8,
    ref_val: DataTypeStorage,
    storage_id: ID,
    pub const clearFlags = ImGuiNextItemData_ClearFlags;
};
pub const LastItemData = extern struct {
    id: ID,
    item_flags: ItemFlags,
    status_flags: ItemStatusFlags,
    rect: Rect,
    nav_rect: Rect,
    display_rect: Rect,
    clip_rect: Rect,
    shortcut: KeyChord,
};
pub const TreeNodeStackData = extern struct {
    id: ID,
    tree_flags: TreeNodeFlags,
    item_flags: ItemFlags,
    nav_rect: Rect,
    draw_lines_x1: f32,
    draw_lines_to_nodes_y2: f32,
    draw_lines_table_column: TableColumnIdx,
};
pub const ErrorRecoveryState = extern struct {
    size_of_window_stack: c_short,
    size_of_id_stack: c_short,
    size_of_tree_stack: c_short,
    size_of_color_stack: c_short,
    size_of_style_var_stack: c_short,
    size_of_font_stack: c_short,
    size_of_focus_scope_stack: c_short,
    size_of_group_stack: c_short,
    size_of_item_flags_stack: c_short,
    size_of_begin_popup_stack: c_short,
    size_of_disabled_stack: c_short,
};
pub const WindowStackData = extern struct {
    window: ?*Window,
    parent_last_item_data_backup: LastItemData,
    stack_sizes_in_begin: ErrorRecoveryState,
    disabled_override_reenable: bool,
    disabled_override_reenable_alpha_backup: f32,
};
pub const ShrinkWidthItem = extern struct {
    index: c_int,
    width: f32,
    initial_width: f32,
};
pub const PtrOrIndex = extern struct {
    ptr: ?*anyopaque,
    index: c_int,
};
pub const DeactivatedItemData = extern struct {
    id: ID,
    elapse_frame: c_int,
    has_been_edited_before: bool,
    is_alive: bool,
};
pub const PopupData = extern struct {
    popup_id: ID,
    window: ?*Window,
    restore_nav_window: ?*Window,
    parent_nav_layer: c_int,
    open_frame_count: c_int,
    open_parent_id: ID,
    open_popup_pos: Vec2,
    open_mouse_pos: Vec2,
};
pub const BitArrayForNamedKeys = extern struct {
    __dummy: [20]u8,
};
pub const InputEventMousePos = extern struct {
    pos_x: f32,
    pos_y: f32,
    mouse_source: MouseSource,
};
pub const InputEventMouseWheel = extern struct {
    wheel_x: f32,
    wheel_y: f32,
    mouse_source: MouseSource,
};
pub const InputEventMouseButton = extern struct {
    button: c_int,
    down: bool,
    mouse_source: MouseSource,
};
pub const InputEventMouseViewport = extern struct {
    hovered_viewport_id: ID,
};
pub const InputEventKey = extern struct {
    key: Key,
    down: bool,
    analog_value: f32,
};
pub const InputEventText = extern struct {
    char: c_uint,
};
pub const InputEventAppFocused = extern struct {
    focused: bool,
};
pub const InputEvent = extern struct {
    type: InputEventType,
    source: InputSource,
    event_id: U32,
    data: anonymoustype3,
    added_by_test_engine: bool,
};
pub const anonymoustype3 = extern union {
    mouse_pos: InputEventMousePos,
    mouse_wheel: InputEventMouseWheel,
    mouse_button: InputEventMouseButton,
    mouse_viewport: InputEventMouseViewport,
    key: InputEventKey,
    text: InputEventText,
    app_focused: InputEventAppFocused,
};
pub const KeyRoutingData = extern struct {
    next_entry_index: KeyRoutingIndex,
    mods: U16,
    routing_curr_score: U16,
    routing_next_score: U16,
    routing_curr: ID,
    routing_next: ID,
};
pub const KeyRoutingTable = extern struct {
    index: [toUsize(Key.named_key_count)]KeyRoutingIndex,
    entries: VectorImGuiKeyRoutingData,
    entries_next: VectorImGuiKeyRoutingData,
    pub const clear = ImGuiKeyRoutingTable_Clear;
};
pub const KeyOwnerData = extern struct {
    owner_curr: ID,
    owner_next: ID,
    lock_this_frame: bool,
    lock_until_release: bool,
};
pub const ListClipperRange = extern struct {
    min: c_int,
    max: c_int,
    pos_to_index_convert: bool,
    pos_to_index_offset_min: S8,
    pos_to_index_offset_max: S8,
    pub const fromIndices = ImGuiListClipperRange_FromIndices;
    pub const fromPositions = ImGuiListClipperRange_FromPositions;
};
pub const ListClipperData = extern struct {
    list_clipper: [*c]ListClipper,
    lossyness_offset: f32,
    step_no: c_int,
    items_frozen: c_int,
    ranges: VectorImGuiListClipperRange,
    pub const reset = ImGuiListClipperData_Reset;
};
pub const NavItemData = extern struct {
    window: ?*Window,
    id: ID,
    focus_scope_id: ID,
    rect_rel: Rect,
    item_flags: ItemFlags,
    dist_box: f32,
    dist_center: f32,
    dist_axial: f32,
    selection_user_data: SelectionUserData,
    pub const clear = ImGuiNavItemData_Clear;
};
pub const FocusScopeData = extern struct {
    id: ID,
    window_id: ID,
};
pub const TypingSelectRequest = extern struct {
    flags: TypingSelectFlags,
    search_buffer_len: c_int,
    search_buffer: [*c]const u8,
    select_request: bool,
    single_char_mode: bool,
    single_char_size: S8,
};
pub const TypingSelectState = extern struct {
    request: TypingSelectRequest,
    search_buffer: [64]u8,
    focus_scope: ID,
    last_request_frame: c_int = 0,
    last_request_time: f32 = 0.0,
    single_char_mode_lock: bool = false,
    pub const clear = ImGuiTypingSelectState_Clear;
};
pub const OldColumnData = extern struct {
    offset_norm: f32,
    offset_norm_before_resize: f32,
    flags: OldColumnFlags,
    clip_rect: Rect,
};
pub const OldColumns = extern struct {
    id: ID,
    flags: OldColumnFlags,
    is_first_frame: bool,
    is_being_resized: bool,
    current: c_int,
    count: c_int,
    off_min_x: f32,
    off_max_x: f32,
    line_min_y: f32,
    line_max_y: f32,
    host_cursor_pos_y: f32,
    host_cursor_max_pos_x: f32,
    host_initial_clip_rect: Rect,
    host_backup_clip_rect: Rect,
    host_backup_parent_work_rect: Rect,
    columns: VectorImGuiOldColumnData,
    splitter: DrawListSplitter,
};
pub const BoxSelectState = opaque {};
pub const MultiSelectTempData = extern struct {
    io: MultiSelectIO,
    storage: [*c]MultiSelectState,
    focus_scope_id: ID,
    flags: MultiSelectFlags,
    scope_rect_min: Vec2,
    backup_cursor_max_pos: Vec2,
    last_submitted_item: SelectionUserData,
    box_select_id: ID,
    key_mods: KeyChord,
    loop_request_set_all: S8,
    is_end_io: bool,
    is_focused: bool,
    is_keyboard_set_range: bool,
    nav_id_passed_by: bool,
    range_src_passed_by: bool,
    range_dst_passed_by: bool,
    pub const clear = ImGuiMultiSelectTempData_Clear;
    pub const clearIO = ImGuiMultiSelectTempData_ClearIO;
};
pub const MultiSelectState = extern struct {
    window: ?*Window,
    id: ID,
    last_frame_active: c_int,
    last_selection_size: c_int,
    range_selected: S8,
    nav_id_selected: S8,
    range_src_item: SelectionUserData,
    nav_id_item: SelectionUserData,
};
pub const DockNode = opaque {};
pub const WindowDockStyle = extern struct {
    colors: [toUsize(WindowDockStyleCol.count)]U32,
};
pub const DockContext = extern struct {
    nodes: Storage,
    requests: VectorImGuiDockRequest,
    nodes_settings: VectorImGuiDockNodeSettings,
    want_full_rebuild: bool,
};
pub const ViewportP = extern struct {
    id: ID,
    flags: ViewportFlags,
    pos: Vec2,
    size: Vec2,
    framebuffer_scale: Vec2,
    work_pos: Vec2,
    work_size: Vec2,
    dpi_scale: f32,
    parent_viewport_id: ID,
    parent_viewport: [*c]Viewport,
    draw_data: [*c]DrawData,
    renderer_user_data: ?*anyopaque,
    platform_user_data: ?*anyopaque,
    platform_handle: ?*anyopaque,
    platform_handle_raw: ?*anyopaque,
    platform_window_created: bool,
    platform_request_move: bool,
    platform_request_resize: bool,
    platform_request_close: bool,
    window: ?*Window,
    idx: c_int,
    last_frame_active: c_int,
    last_focused_stamp_count: c_int,
    last_name_hash: ID,
    last_pos: Vec2,
    last_size: Vec2,
    alpha: f32,
    last_alpha: f32,
    last_focused_had_nav_window: bool,
    platform_monitor: c_short,
    bg_fg_draw_lists_last_frame: [2]c_int,
    bg_fg_draw_lists: [2][*c]DrawList,
    draw_data_p: DrawData,
    draw_data_builder: DrawDataBuilder,
    last_platform_pos: Vec2,
    last_platform_size: Vec2,
    last_renderer_size: Vec2,
    work_inset_min: Vec2,
    work_inset_max: Vec2,
    build_work_inset_min: Vec2,
    build_work_inset_max: Vec2,
    pub const clearRequestFlags = ImGuiViewportP_ClearRequestFlags;
    pub const calcWorkRectPos = ImGuiViewportP_CalcWorkRectPos;
    pub const calcWorkRectSize = ImGuiViewportP_CalcWorkRectSize;
    pub const updateWorkRect = ImGuiViewportP_UpdateWorkRect;
    pub const getMainRect = ImGuiViewportP_GetMainRect;
    pub const getWorkRect = ImGuiViewportP_GetWorkRect;
    pub const getBuildWorkRect = ImGuiViewportP_GetBuildWorkRect;
};
pub const WindowSettings = extern struct {
    id: ID,
    pos: Vec2ih,
    size: Vec2ih,
    viewport_pos: Vec2ih,
    viewport_id: ID,
    dock_id: ID,
    class_id: ID,
    dock_order: c_short,
    collapsed: bool,
    is_child: bool,
    want_apply: bool,
    want_delete: bool,
    pub const getName = ImGuiWindowSettings_GetName;
};
pub const SettingsHandler = extern struct {
    type_name: [*c]const u8,
    type_hash: ID,
    clear_all_fn: *const fn(?*Context, [*c]SettingsHandler, ) callconv(.c) void,
    read_init_fn: *const fn(?*Context, [*c]SettingsHandler, ) callconv(.c) void,
    read_open_fn: *const fn(?*Context, [*c]SettingsHandler, [*c]const u8, ) callconv(.c) ?*anyopaque,
    read_line_fn: *const fn(?*Context, [*c]SettingsHandler, ?*anyopaque, [*c]const u8, ) callconv(.c) void,
    apply_all_fn: *const fn(?*Context, [*c]SettingsHandler, ) callconv(.c) void,
    write_all_fn: *const fn(?*Context, [*c]SettingsHandler, [*c]TextBuffer, ) callconv(.c) void,
    user_data: ?*anyopaque,
};
pub const LocEntry = extern struct {
    key: LocKey,
    text: [*c]const u8,
};
pub const DebugAllocEntry = extern struct {
    frame_count: c_int,
    alloc_count: S16,
    free_count: S16,
};
pub const DebugAllocInfo = extern struct {
    total_alloc_count: c_int,
    total_free_count: c_int,
    last_entries_idx: S16,
    last_entries_buf: [6]DebugAllocEntry,
};
pub const MetricsConfig = extern struct {
    show_debug_log: bool = false,
    show_id_stack_tool: bool = false,
    show_windows_rects: bool = false,
    show_windows_begin_order: bool = false,
    show_tables_rects: bool = false,
    show_draw_cmd_mesh: bool = true,
    show_draw_cmd_bounding_boxes: bool = true,
    show_text_encoding_viewer: bool = false,
    show_texture_used_rect: bool = false,
    show_docking_nodes: bool = false,
    show_windows_rects_type: c_int = -1,
    show_tables_rects_type: c_int = -1,
    highlight_monitor_idx: c_int = -1,
    highlight_viewport_id: ID = 0,
    show_font_preview: bool = true,
};
pub const StackLevelInfo = extern struct {
    id: ID,
    query_frame_count: S8,
    query_success: bool,
    data_type: S8,
    desc_offset: c_int,
};
pub const DebugItemPathQuery = extern struct {
    main_id: ID,
    active: bool,
    complete: bool,
    step: S8,
    results: VectorImGuiStackLevelInfo,
    results_desc_buf: TextBuffer,
    result_path_buf: TextBuffer,
};
pub const IDStackTool = extern struct {
    opt_hex_encode_non_ascii_chars: bool,
    opt_copy_to_clipboard_on_ctrl_c: bool,
    last_active_frame: c_int,
    copy_to_clipboard_last_time: f32,
};
pub const ContextHook = extern struct {
    hook_id: ID,
    type: ContextHookType,
    owner: ID,
    callback: ContextHookCallback,
    user_data: ?*anyopaque,
};
pub const WindowTempData = extern struct {
    cursor_pos: Vec2,
    cursor_pos_prev_line: Vec2,
    cursor_start_pos: Vec2,
    cursor_max_pos: Vec2,
    ideal_max_pos: Vec2,
    curr_line_size: Vec2,
    prev_line_size: Vec2,
    curr_line_text_base_offset: f32,
    prev_line_text_base_offset: f32,
    is_same_line: bool,
    is_set_pos: bool,
    indent: Vec1,
    columns_offset: Vec1,
    group_offset: Vec1,
    cursor_start_pos_lossyness: Vec2,
    nav_layer_current: NavLayer,
    nav_layers_active_mask: c_short,
    nav_layers_active_mask_next: c_short,
    nav_is_scroll_pushable_x: bool,
    nav_hide_highlight_one_frame: bool,
    nav_window_has_scroll_y: bool,
    menu_bar_appending: bool,
    menu_bar_offset: Vec2,
    menu_columns: MenuColumns,
    tree_depth: c_int,
    tree_has_stack_data_depth_mask: U32,
    tree_records_clipped_nodes_y2mask: U32,
    child_windows: VectorImGuiWindowPtr,
    state_storage: [*c]Storage,
    current_columns: [*c]OldColumns,
    current_table_idx: c_int,
    layout_type: LayoutType,
    parent_layout_type: LayoutType,
    modal_dim_bg_color: U32,
    window_item_status_flags: ItemStatusFlags,
    child_item_status_flags: ItemStatusFlags,
    dock_tab_item_status_flags: ItemStatusFlags,
    dock_tab_item_rect: Rect,
    item_width: f32,
    text_wrap_pos: f32,
    item_width_stack: Vectorfloat,
    text_wrap_pos_stack: Vectorfloat,
};
pub const Window = opaque {};
pub const TabItem = extern struct {
    id: ID,
    flags: TabItemFlags,
    window: ?*Window,
    last_frame_visible: c_int,
    last_frame_selected: c_int,
    offset: f32,
    width: f32,
    content_width: f32,
    requested_width: f32,
    name_offset: S32,
    begin_order: S16,
    index_during_layout: S16,
    want_close: bool,
};
pub const TabBar = extern struct {
    window: ?*Window,
    tabs: VectorImGuiTabItem,
    flags: TabBarFlags,
    id: ID,
    selected_tab_id: ID,
    next_selected_tab_id: ID,
    visible_tab_id: ID,
    curr_frame_visible: c_int,
    prev_frame_visible: c_int,
    bar_rect: Rect,
    bar_rect_prev_width: f32,
    curr_tabs_contents_height: f32,
    prev_tabs_contents_height: f32,
    width_all_tabs: f32,
    width_all_tabs_ideal: f32,
    scrolling_anim: f32,
    scrolling_target: f32,
    scrolling_target_dist_to_visibility: f32,
    scrolling_speed: f32,
    scrolling_rect_min_x: f32,
    scrolling_rect_max_x: f32,
    separator_min_x: f32,
    separator_max_x: f32,
    reorder_request_tab_id: ID,
    reorder_request_offset: S16,
    begin_count: S8,
    want_layout: bool,
    visible_tab_was_submitted: bool,
    tabs_added_new: bool,
    scroll_button_enabled: bool,
    tabs_active_count: S16,
    last_tab_item_idx: S16,
    item_spacing_y: f32,
    frame_padding: Vec2,
    backup_cursor_pos: Vec2,
    tabs_names: TextBuffer,
};
pub const TableColumn = opaque {};
pub const TableCellData = extern struct {
    bg_color: U32,
    column: TableColumnIdx,
};
pub const TableHeaderData = extern struct {
    index: TableColumnIdx,
    text_color: U32,
    bg_color0: U32,
    bg_color1: U32,
};
pub const TableInstanceData = extern struct {
    table_instance_id: ID,
    last_outer_height: f32,
    last_top_headers_row_height: f32,
    last_frozen_height: f32,
    hovered_row_last: c_int,
    hovered_row_next: c_int,
};
pub const Table = opaque {};
pub const TableTempData = extern struct {
    window_id: ID,
    table_index: c_int,
    last_time_active: f32,
    angled_headers_extra_width: f32,
    angled_headers_requests: VectorImGuiTableHeaderData,
    user_outer_size: Vec2,
    draw_splitter: DrawListSplitter,
    host_backup_work_rect: Rect,
    host_backup_parent_work_rect: Rect,
    host_backup_prev_line_size: Vec2,
    host_backup_curr_line_size: Vec2,
    host_backup_cursor_max_pos: Vec2,
    host_backup_columns_offset: Vec1,
    host_backup_item_width: f32,
    host_backup_item_width_stack_size: c_int,
};
pub const TableColumnSettings = opaque {};
pub const TableSettings = extern struct {
    id: ID,
    save_flags: TableFlags,
    ref_scale: f32,
    columns_count: TableColumnIdx,
    columns_count_max: TableColumnIdx,
    want_apply: bool,
    pub const getColumnSettings = ImGuiTableSettings_GetColumnSettings;
};
pub const FontAtlasRectEntry = opaque {};
pub const VectorImFontAtlasRectEntry = extern struct {
    size: c_int,
    capacity: c_int,
    data: ?*FontAtlasRectEntry,
};
pub const FontAtlasPostProcessData = extern struct {
    font_atlas: [*c]FontAtlas,
    font: [*c]Font,
    font_src: [*c]FontConfig,
    font_baked: [*c]FontBaked,
    glyph: [*c]FontGlyph,
    pixels: ?*anyopaque,
    format: TextureFormat,
    pitch: c_int,
    width: c_int,
    height: c_int,
};
pub const stbrpnode = opaque {};
pub const Vectorstbrpnodeim = extern struct {
    size: c_int,
    capacity: c_int,
    data: [*c]stbrpnodeim,
};
pub const stbrpcontextopaque = extern struct {
    data: [80]u8,
};
};
// It's unclear to me where the generator gets this define (maybe it's directly from the original
// cpp header?), so we generate it manually.
pub fn col32(r: u32, g: u32, b: u32, a: u32) u32 {
    return a << IM_COL32_A_SHIFT |
        b << IM_COL32_B_SHIFT |
        g << IM_COL32_G_SHIFT |
        r << IM_COL32_R_SHIFT;
}

// Start of postfix

