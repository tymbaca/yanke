package cimgui

import c "core:c"

when ODIN_OS == .Darwin {
	when ODIN_ARCH == .arm64 {
		foreign import imgui {"libimgui_macos_arm64.a", "system:c++"}
	} else when ODIN_ARCH == .amd64 {
		foreign import imgui {"libimgui_macos_x64.a", "system:c++"}
	}
} else when ODIN_OS == .Linux && ODIN_ARCH == .amd64 {
	foreign import imgui {"libimgui_linux_x64.a", "system:c++"}
} else when ODIN_OS == .Windows && ODIN_ARCH == .amd64 {
	foreign import imgui {"libimgui_windows_x64.lib"}
} else {
	#panic("cimgui: unsupported platform")
}

_ :: c

ImVec2_t :: struct {
	x: c.float,
	y: c.float,
}

ImVec2 :: ImVec2_t

ImVec4_t :: struct {
	x: c.float,
	y: c.float,
	z: c.float,
	w: c.float,
}

ImVec4 :: ImVec4_t

ImTextureRef_t :: struct {
	_TexData: ^ImTextureData,
	_TexID: ImTextureID,
}

ImTextureRef :: ImTextureRef_t

ImVector_ImGuiTextFilterItem_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImGuiTextFilterItem,
}

ImVector_ImGuiTextFilterItem :: ImVector_ImGuiTextFilterItem_t

ImVector_char_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^c.char,
}

ImVector_char :: ImVector_char_t

ImVector_ImGuiStoragePair_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImGuiStoragePair,
}

ImVector_ImGuiStoragePair :: ImVector_ImGuiStoragePair_t

ImVector_ImGuiSelectionRequest_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImGuiSelectionRequest,
}

ImVector_ImGuiSelectionRequest :: ImVector_ImGuiSelectionRequest_t

ImVector_ImDrawChannel_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImDrawChannel,
}

ImVector_ImDrawChannel :: ImVector_ImDrawChannel_t

ImVector_ImDrawCmd_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImDrawCmd,
}

ImVector_ImDrawCmd :: ImVector_ImDrawCmd_t

ImVector_ImDrawIdx_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImDrawIdx,
}

ImVector_ImDrawIdx :: ImVector_ImDrawIdx_t

ImVector_ImDrawVert_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImDrawVert,
}

ImVector_ImDrawVert :: ImVector_ImDrawVert_t

ImVector_ImVec2_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImVec2,
}

ImVector_ImVec2 :: ImVector_ImVec2_t

ImVector_ImVec4_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImVec4,
}

ImVector_ImVec4 :: ImVector_ImVec4_t

ImVector_ImTextureRef_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImTextureRef,
}

ImVector_ImTextureRef :: ImVector_ImTextureRef_t

ImVector_ImU8_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImU8,
}

ImVector_ImU8 :: ImVector_ImU8_t

ImVector_ImDrawListPtr_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^^ImDrawList,
}

ImVector_ImDrawListPtr :: ImVector_ImDrawListPtr_t

ImVector_ImTextureRect_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImTextureRect,
}

ImVector_ImTextureRect :: ImVector_ImTextureRect_t

ImVector_ImU32_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImU32,
}

ImVector_ImU32 :: ImVector_ImU32_t

ImVector_ImWchar_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImWchar,
}

ImVector_ImWchar :: ImVector_ImWchar_t

ImVector_ImFontPtr_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^^ImFont,
}

ImVector_ImFontPtr :: ImVector_ImFontPtr_t

ImVector_ImFontConfig_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImFontConfig,
}

ImVector_ImFontConfig :: ImVector_ImFontConfig_t

ImVector_ImDrawListSharedDataPtr_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^^ImDrawListSharedData,
}

ImVector_ImDrawListSharedDataPtr :: ImVector_ImDrawListSharedDataPtr_t

ImVector_float_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^c.float,
}

ImVector_float :: ImVector_float_t

ImVector_ImU16_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImU16,
}

ImVector_ImU16 :: ImVector_ImU16_t

ImVector_ImFontGlyph_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImFontGlyph,
}

ImVector_ImFontGlyph :: ImVector_ImFontGlyph_t

ImVector_ImFontConfigPtr_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^^ImFontConfig,
}

ImVector_ImFontConfigPtr :: ImVector_ImFontConfigPtr_t

ImVector_ImGuiPlatformMonitor_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^ImGuiPlatformMonitor,
}

ImVector_ImGuiPlatformMonitor :: ImVector_ImGuiPlatformMonitor_t

ImVector_ImTextureDataPtr_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^^ImTextureData,
}

ImVector_ImTextureDataPtr :: ImVector_ImTextureDataPtr_t

ImVector_ImGuiViewportPtr_t :: struct {
	Size: c.int,
	Capacity: c.int,
	Data: ^^ImGuiViewport,
}

ImVector_ImGuiViewportPtr :: ImVector_ImGuiViewportPtr_t

ImGuiTextFilterItem_t :: struct {}

ImGuiTextFilterItem :: ImGuiTextFilterItem_t

ImSmallStack__ImDrawFlags_3_ImU16_t :: struct {
	LocalData: [3]ImDrawFlags,
	Size: ImU16,
	_pad1: [2]u8,
}

ImSmallStack__ImDrawFlags_3_ImU16 :: ImSmallStack__ImDrawFlags_3_ImU16_t

ImDrawCmdHeader_t :: struct {
	ClipRect: ImVec4,
	TexRef: ImTextureRef,
	VtxOffset: c.uint,
	_pad1: [4]u8,
}

ImDrawCmdHeader :: ImDrawCmdHeader_t

ImDrawIdx :: c.ushort

ImGuiID :: c.uint

ImS8 :: c.schar

ImU8 :: c.uchar

ImS16 :: c.short

ImU16 :: c.ushort

ImS32 :: c.int

ImU32 :: c.uint

ImS64 :: c.longlong

ImU64 :: c.ulonglong

ImDrawChannel_t :: struct {
	_CmdBuffer: ImVector_ImDrawCmd,
	_IdxBuffer: ImVector_ImDrawIdx,
}

ImDrawChannel :: ImDrawChannel_t

ImDrawCmd_t :: struct {
	ClipRect: ImVec4,
	TexRef: ImTextureRef,
	VtxOffset: c.uint,
	IdxOffset: c.uint,
	ElemCount: c.uint,
	_pad1: [4]u8,
	UserCallback: ImDrawCallback,
	UserCallbackData: rawptr,
	UserCallbackDataSize: c.int,
	UserCallbackDataOffset: c.int,
}

ImDrawCmd :: ImDrawCmd_t

ImDrawData_t :: struct {
	Valid: c.bool,
	_pad1: [3]u8,
	FrameCount: c.int,
	TotalIdxCount: c.int,
	TotalVtxCount: c.int,
	CmdLists: ImVector_ImDrawListPtr,
	DisplayPos: ImVec2,
	DisplaySize: ImVec2,
	FramebufferScale: ImVec2,
	OwnerViewport: ^ImGuiViewport,
	Textures: ^ImVector_ImTextureDataPtr,
	CmdListsCount: c.int,
	_pad2: [4]u8,
}

ImDrawData :: ImDrawData_t

ImDrawList_t :: struct {
	CmdBuffer: ImVector_ImDrawCmd,
	IdxBuffer: ImVector_ImDrawIdx,
	VtxBuffer: ImVector_ImDrawVert,
	Flags: ImDrawFlags,
	_VtxCurrentIdx: c.uint,
	_Data: ^ImDrawListSharedData,
	_VtxWritePtr: ^ImDrawVert,
	_IdxWritePtr: ^ImDrawIdx,
	_Path: ImVector_ImVec2,
	_CmdHeader: ImDrawCmdHeader,
	_Splitter: ImDrawListSplitter,
	_ClipRectStack: ImVector_ImVec4,
	_TextureStack: ImVector_ImTextureRef,
	_CallbacksDataBuf: ImVector_ImU8,
	_DrawFlagsStack: ImSmallStack__ImDrawFlags_3_ImU16,
	_FringeScale: c.float,
	_InvFringeScale: c.float,
	_FringeScaleIsInteger: c.bool,
	_pad1: [7]u8,
	_OwnerName: cstring,
}

ImDrawList :: ImDrawList_t

ImDrawListSharedData_t :: struct {}

ImDrawListSharedData :: ImDrawListSharedData_t

ImDrawListSplitter_t :: struct {
	_Current: c.int,
	_Count: c.int,
	_Channels: ImVector_ImDrawChannel,
}

ImDrawListSplitter :: ImDrawListSplitter_t

ImDrawVert_t :: struct {
	pos: ImVec2,
	uv: ImVec2,
	col: ImU32,
}

ImDrawVert :: ImDrawVert_t

ImFont_t :: struct {
	LastBaked: ^ImFontBaked,
	OwnerAtlas: ^ImFontAtlas,
	Flags: ImFontFlags,
	CurrentRasterizerDensity: c.float,
	FontId: ImGuiID,
	LegacySize: c.float,
	Sources: ImVector_ImFontConfigPtr,
	EllipsisChar: ImWchar,
	FallbackChar: ImWchar,
	Used8kPagesMap: [1]ImU8,
	EllipsisAutoBake: c.bool,
	_pad1: [2]u8,
	RemapPairs: ImGuiStorage,
	Scale: c.float,
	_pad2: [4]u8,
}

ImFont :: ImFont_t

ImFontAtlas_t :: struct {
	Flags: ImFontAtlasFlags,
	TexDesiredFormat: ImTextureFormat,
	TexGlyphPadding: c.int,
	TexMinWidth: c.int,
	TexMinHeight: c.int,
	TexMaxWidth: c.int,
	TexMaxHeight: c.int,
	_pad1: [4]u8,
	UserData: rawptr,
	using _: struct #raw_union {
		TexRef: ImTextureRef,
		TexID: ImTextureRef,
	},
	TexData: ^ImTextureData,
	TexList: ImVector_ImTextureDataPtr,
	Locked: c.bool,
	RendererHasTextures: c.bool,
	TexIsBuilt: c.bool,
	TexPixelsUseColors: c.bool,
	TexUvScale: ImVec2,
	TexUvWhitePixel: ImVec2,
	_pad2: [4]u8,
	Fonts: ImVector_ImFontPtr,
	Sources: ImVector_ImFontConfig,
	TexNextUniqueID: c.int,
	FontNextUniqueID: c.int,
	DrawListSharedDatas: ImVector_ImDrawListSharedDataPtr,
	Builder: ^ImFontAtlasBuilder,
	FontLoader: ^ImFontLoader,
	FontLoaderName: cstring,
	FontLoaderData: rawptr,
	FontLoaderFlags: c.uint,
	RefCount: c.int,
	OwnerContext: ^ImGuiContext,
	TempRect: ImFontAtlasRect,
}

ImFontAtlas :: ImFontAtlas_t

ImFontAtlasBuilder_t :: struct {}

ImFontAtlasBuilder :: ImFontAtlasBuilder_t

ImFontAtlasRect_t :: struct {
	x: c.ushort,
	y: c.ushort,
	w: c.ushort,
	h: c.ushort,
	uv0: ImVec2,
	uv1: ImVec2,
}

ImFontAtlasRect :: ImFontAtlasRect_t

ImFontBaked_t :: struct {
	IndexAdvanceX: ImVector_float,
	FallbackAdvanceX: c.float,
	Size: c.float,
	RasterizerDensity: c.float,
	_pad1: [4]u8,
	IndexLookup: ImVector_ImU16,
	Glyphs: ImVector_ImFontGlyph,
	FallbackGlyphIndex: c.int,
	Ascent: c.float,
	Descent: c.float,
	using _: bit_field u32 {
		MetricsTotalSurface: u32 | 26,
		WantDestroy: u32 | 1,
		LoadNoFallback: u32 | 1,
		LoadNoRenderOnLayout: u32 | 1,
	},
	LastUsedFrame: c.int,
	BakedId: ImGuiID,
	OwnerFont: ^ImFont,
	FontLoaderDatas: rawptr,
}

ImFontBaked :: ImFontBaked_t

ImFontConfig_t :: struct {
	Name: [40]c.char,
	FontData: rawptr,
	FontDataSize: c.int,
	FontDataOwnedByAtlas: c.bool,
	MergeMode: c.bool,
	PixelSnapH: c.bool,
	OversampleH: ImS8,
	OversampleV: ImS8,
	_pad1: [1]u8,
	EllipsisChar: ImWchar,
	SizePixels: c.float,
	GlyphRanges: ^ImWchar,
	GlyphExcludeRanges: ^ImWchar,
	GlyphOffset: ImVec2,
	GlyphMinAdvanceX: c.float,
	GlyphMaxAdvanceX: c.float,
	GlyphExtraAdvanceX: c.float,
	FontNo: ImU32,
	FontLoaderFlags: c.uint,
	RasterizerMultiply: c.float,
	RasterizerDensity: c.float,
	ExtraSizeScale: c.float,
	Flags: ImFontFlags,
	_pad2: [4]u8,
	DstFont: ^ImFont,
	FontLoader: ^ImFontLoader,
	FontLoaderData: rawptr,
	PixelSnapV: c.bool,
	_pad3: [7]u8,
}

ImFontConfig :: ImFontConfig_t

ImFontGlyph_t :: struct {
	using _: bit_field u32 {
		Colored: u32 | 1,
		Visible: u32 | 1,
		SourceIdx: u32 | 4,
		Codepoint: u32 | 26,
	},
	AdvanceX: c.float,
	X0: c.float,
	Y0: c.float,
	X1: c.float,
	Y1: c.float,
	U0: c.float,
	V0: c.float,
	U1: c.float,
	V1: c.float,
	PackId: c.int,
}

ImFontGlyph :: ImFontGlyph_t

ImFontGlyphRangesBuilder_t :: struct {
	UsedChars: ImVector_ImU32,
}

ImFontGlyphRangesBuilder :: ImFontGlyphRangesBuilder_t

ImFontLoader_t :: struct {}

ImFontLoader :: ImFontLoader_t

ImTextureData_t :: struct {
	UniqueID: c.int,
	Status: ImTextureStatus,
	BackendUserData: rawptr,
	QueueUserData: rawptr,
	TexID: ImTextureID,
	Format: ImTextureFormat,
	Width: c.int,
	Height: c.int,
	BytesPerPixel: c.int,
	Pixels: ^c.uchar,
	UsedRect: ImTextureRect,
	UpdateRect: ImTextureRect,
	Updates: ImVector_ImTextureRect,
	UnusedFrames: c.int,
	RefCount: c.ushort,
	UseColors: c.bool,
	WantDestroyNextFrame: c.bool,
}

ImTextureData :: ImTextureData_t

ImTextureRect_t :: struct {
	x: c.ushort,
	y: c.ushort,
	w: c.ushort,
	h: c.ushort,
}

ImTextureRect :: ImTextureRect_t

ImColor_t :: struct {
	Value: ImVec4,
}

ImColor :: ImColor_t

ImGuiContext_t :: struct {}

ImGuiContext :: ImGuiContext_t

ImGuiIO_t :: struct {
	ConfigFlags: ImGuiConfigFlags,
	BackendFlags: ImGuiBackendFlags,
	DisplaySize: ImVec2,
	DisplayFramebufferScale: ImVec2,
	DeltaTime: c.float,
	IniSavingRate: c.float,
	IniFilename: cstring,
	LogFilename: cstring,
	UserData: rawptr,
	Fonts: ^ImFontAtlas,
	FontDefault: ^ImFont,
	FontAllowUserScaling: c.bool,
	ConfigNavSwapGamepadButtons: c.bool,
	ConfigNavMoveSetMousePos: c.bool,
	ConfigNavCaptureKeyboard: c.bool,
	ConfigNavEscapeClearFocusItem: c.bool,
	ConfigNavEscapeClearFocusWindow: c.bool,
	ConfigNavCursorVisibleAuto: c.bool,
	ConfigNavCursorVisibleAlways: c.bool,
	ConfigDockingNoSplit: c.bool,
	ConfigDockingNoDockingOver: c.bool,
	ConfigDockingWithShift: c.bool,
	ConfigDockingAlwaysTabBar: c.bool,
	ConfigDockingTransparentPayload: c.bool,
	ConfigViewportsNoAutoMerge: c.bool,
	ConfigViewportsNoTaskBarIcon: c.bool,
	ConfigViewportsNoDecoration: c.bool,
	ConfigViewportsNoDefaultParent: c.bool,
	ConfigViewportsPlatformFocusSetsImGuiFocus: c.bool,
	ConfigDpiScaleFonts: c.bool,
	ConfigDpiScaleViewports: c.bool,
	ConfigMacOSXBehaviors: c.bool,
	ConfigInputTrickleEventQueue: c.bool,
	ConfigInputTextCursorBlink: c.bool,
	ConfigInputTextEnterKeepActive: c.bool,
	ConfigColorEditFlags: ImGuiColorEditFlags,
	ConfigDragClickToInputText: c.bool,
	ConfigWindowsResizeFromEdges: c.bool,
	ConfigWindowsMoveFromTitleBarOnly: c.bool,
	ConfigWindowsCopyContentsWithCtrlC: c.bool,
	ConfigScrollbarScrollByPage: c.bool,
	ConfigIniSettingsSaveLastUsedDate: c.bool,
	_pad1: [2]u8,
	ConfigIniSettingsAutoDiscardMonths: c.int,
	ConfigDebugIniSettings: c.bool,
	MouseDrawCursor: c.bool,
	_pad2: [2]u8,
	ConfigMemoryCompactTimer: c.float,
	MouseDoubleClickTime: c.float,
	MouseDoubleClickMaxDist: c.float,
	MouseSingleClickDelay: c.float,
	MouseDragThreshold: c.float,
	KeyRepeatDelay: c.float,
	KeyRepeatRate: c.float,
	ConfigErrorRecovery: c.bool,
	ConfigErrorRecoveryEnableAssert: c.bool,
	ConfigErrorRecoveryEnableDebugLog: c.bool,
	ConfigErrorRecoveryEnableTooltip: c.bool,
	ConfigDebugIsDebuggerPresent: c.bool,
	ConfigDebugHighlightIdConflicts: c.bool,
	ConfigDebugHighlightIdConflictsShowItemPicker: c.bool,
	ConfigDebugBeginReturnValueOnce: c.bool,
	ConfigDebugBeginReturnValueLoop: c.bool,
	ConfigDebugIgnoreFocusLoss: c.bool,
	ConfigDebugDrawListDefaultsToStrokeLegacy: c.bool,
	_pad3: [5]u8,
	BackendPlatformName: cstring,
	BackendRendererName: cstring,
	BackendPlatformUserData: rawptr,
	BackendRendererUserData: rawptr,
	BackendLanguageUserData: rawptr,
	WantCaptureMouse: c.bool,
	WantCaptureKeyboard: c.bool,
	WantTextInput: c.bool,
	WantSetMousePos: c.bool,
	WantSaveIniSettings: c.bool,
	NavActive: c.bool,
	NavVisible: c.bool,
	_pad4: [1]u8,
	Framerate: c.float,
	MetricsRenderVertices: c.int,
	MetricsRenderIndices: c.int,
	MetricsRenderWindows: c.int,
	MetricsActiveWindows: c.int,
	MouseDelta: ImVec2,
	_pad5: [4]u8,
	Ctx: ^ImGuiContext,
	MousePos: ImVec2,
	MouseDown: [5]c.bool,
	_pad6: [3]u8,
	MouseWheel: c.float,
	MouseWheelH: c.float,
	MouseSource: ImGuiMouseSource,
	MouseHoveredViewport: ImGuiID,
	KeyCtrl: c.bool,
	KeyShift: c.bool,
	KeyAlt: c.bool,
	KeySuper: c.bool,
	KeyMods: ImGuiKeyChord,
	KeysData: [155]ImGuiKeyData,
	WantCaptureMouseUnlessPopupClose: c.bool,
	_pad7: [3]u8,
	MousePosPrev: ImVec2,
	MouseClickedPos: [5]ImVec2,
	_pad8: [4]u8,
	MouseClickedTime: [5]c.double,
	MouseClicked: [5]c.bool,
	MouseDoubleClicked: [5]c.bool,
	MouseClickedCount: [5]ImU16,
	MouseClickedLastCount: [5]ImU16,
	MouseReleased: [5]c.bool,
	_pad9: [5]u8,
	MouseReleasedTime: [5]c.double,
	MouseDownOwned: [5]c.bool,
	MouseDownOwnedUnlessPopupClose: [5]c.bool,
	MouseWheelRequestAxisSwap: c.bool,
	MouseCtrlLeftAsRightClick: c.bool,
	MouseDownDuration: [5]c.float,
	MouseDownDurationPrev: [5]c.float,
	MouseDragMaxDistanceAbs: [5]ImVec2,
	MouseDragMaxDistanceSqr: [5]c.float,
	PenPressure: c.float,
	AppFocusLost: c.bool,
	AppAcceptingEvents: c.bool,
	InputQueueSurrogate: ImWchar16,
	InputQueueCharacters: ImVector_ImWchar,
	FontGlobalScale: c.float,
	_pad10: [4]u8,
	GetClipboardTextFn: proc "c" (_0: rawptr) -> cstring,
	SetClipboardTextFn: proc "c" (_0: rawptr, _1: cstring),
	ClipboardUserData: rawptr,
}

ImGuiIO :: ImGuiIO_t

ImGuiInputTextCallbackData_t :: struct {
	Ctx: ^ImGuiContext,
	EventFlag: ImGuiInputTextFlags,
	Flags: ImGuiInputTextFlags,
	UserData: rawptr,
	ID: ImGuiID,
	EventKey: ImGuiKey,
	EventChar: ImWchar,
	EventActivated: c.bool,
	BufDirty: c.bool,
	_pad1: [4]u8,
	Buf: ^c.char,
	BufTextLen: c.int,
	BufSize: c.int,
	CursorPos: c.int,
	SelectionStart: c.int,
	SelectionEnd: c.int,
	_pad2: [4]u8,
}

ImGuiInputTextCallbackData :: ImGuiInputTextCallbackData_t

ImGuiKeyData_t :: struct {
	Down: c.bool,
	_pad1: [3]u8,
	DownDuration: c.float,
	DownDurationPrev: c.float,
	AnalogValue: c.float,
}

ImGuiKeyData :: ImGuiKeyData_t

ImGuiListClipper_t :: struct {
	DisplayStart: c.int,
	DisplayEnd: c.int,
	UserIndex: c.int,
	ItemsCount: c.int,
	ItemsHeight: c.float,
	Flags: ImGuiListClipperFlags,
	StartPosY: c.double,
	StartSeekOffsetY: c.double,
	Ctx: ^ImGuiContext,
	TempData: rawptr,
}

ImGuiListClipper :: ImGuiListClipper_t

ImGuiMultiSelectIO_t :: struct {
	Requests: ImVector_ImGuiSelectionRequest,
	RangeSrcItem: ImGuiSelectionUserData,
	NavIdItem: ImGuiSelectionUserData,
	NavIdSelected: c.bool,
	RangeSrcReset: c.bool,
	_pad1: [2]u8,
	ItemsCount: c.int,
}

ImGuiMultiSelectIO :: ImGuiMultiSelectIO_t

ImGuiPayload_t :: struct {
	Data: rawptr,
	DataSize: c.int,
	SourceId: ImGuiID,
	SourceParentId: ImGuiID,
	DataFrameCount: c.int,
	DataType: [33]c.char,
	Preview: c.bool,
	Delivery: c.bool,
	_pad1: [5]u8,
}

ImGuiPayload :: ImGuiPayload_t

ImGuiPlatformIO_t :: struct {
	Platform_GetClipboardTextFn: proc "c" (_0: ^ImGuiContext) -> cstring,
	Platform_SetClipboardTextFn: proc "c" (_0: ^ImGuiContext, _1: cstring),
	Platform_ClipboardUserData: rawptr,
	Platform_OpenInShellFn: proc "c" (_0: ^ImGuiContext, _1: cstring) -> c.bool,
	Platform_OpenInShellUserData: rawptr,
	Platform_SetImeDataFn: proc "c" (_0: ^ImGuiContext, _1: ^ImGuiViewport, _2: ^ImGuiPlatformImeData),
	Platform_ImeUserData: rawptr,
	Platform_LocaleDecimalPoint: ImWchar,
	_pad1: [2]u8,
	Platform_SessionDate: c.int,
	Renderer_TextureMaxWidth: c.int,
	Renderer_TextureMaxHeight: c.int,
	Renderer_RenderState: rawptr,
	DrawCallback_ResetRenderState: ImDrawCallback,
	DrawCallback_SetSamplerLinear: ImDrawCallback,
	DrawCallback_SetSamplerNearest: ImDrawCallback,
	DrawCallback_SetSamplerFromTex: ImDrawCallback,
	Platform_CreateWindow: proc "c" (_0: ^ImGuiViewport),
	Platform_DestroyWindow: proc "c" (_0: ^ImGuiViewport),
	Platform_ShowWindow: proc "c" (_0: ^ImGuiViewport),
	Platform_SetWindowPos: proc "c" (_0: ^ImGuiViewport, _1: ImVec2),
	Platform_GetWindowPos: proc "c" (_0: ^ImGuiViewport) -> ImVec2,
	Platform_SetWindowSize: proc "c" (_0: ^ImGuiViewport, _1: ImVec2),
	Platform_GetWindowSize: proc "c" (_0: ^ImGuiViewport) -> ImVec2,
	Platform_GetWindowFramebufferScale: proc "c" (_0: ^ImGuiViewport) -> ImVec2,
	Platform_SetWindowFocus: proc "c" (_0: ^ImGuiViewport),
	Platform_GetWindowFocus: proc "c" (_0: ^ImGuiViewport) -> c.bool,
	Platform_GetWindowMinimized: proc "c" (_0: ^ImGuiViewport) -> c.bool,
	Platform_SetWindowTitle: proc "c" (_0: ^ImGuiViewport, _1: cstring),
	Platform_SetWindowAlpha: proc "c" (_0: ^ImGuiViewport, _1: c.float),
	Platform_UpdateWindow: proc "c" (_0: ^ImGuiViewport),
	Platform_RenderWindow: proc "c" (_0: ^ImGuiViewport, _1: rawptr),
	Platform_SwapBuffers: proc "c" (_0: ^ImGuiViewport, _1: rawptr),
	Platform_GetWindowDpiScale: proc "c" (_0: ^ImGuiViewport) -> c.float,
	Platform_OnChangedViewport: proc "c" (_0: ^ImGuiViewport),
	Platform_GetWindowWorkAreaInsets: proc "c" (_0: ^ImGuiViewport) -> ImVec4,
	Platform_CreateVkSurface: proc "c" (_0: ^ImGuiViewport, _1: ImU64, _2: rawptr, _3: ^ImU64) -> c.int,
	Renderer_CreateWindow: proc "c" (_0: ^ImGuiViewport),
	Renderer_DestroyWindow: proc "c" (_0: ^ImGuiViewport),
	Renderer_SetWindowSize: proc "c" (_0: ^ImGuiViewport, _1: ImVec2),
	Renderer_RenderWindow: proc "c" (_0: ^ImGuiViewport, _1: rawptr),
	Renderer_SwapBuffers: proc "c" (_0: ^ImGuiViewport, _1: rawptr),
	Monitors: ImVector_ImGuiPlatformMonitor,
	Textures: ImVector_ImTextureDataPtr,
	Viewports: ImVector_ImGuiViewportPtr,
}

ImGuiPlatformIO :: ImGuiPlatformIO_t

ImGuiPlatformImeData_t :: struct {
	WantVisible: c.bool,
	WantTextInput: c.bool,
	_pad1: [2]u8,
	InputPos: ImVec2,
	InputLineHeight: c.float,
	ViewportId: ImGuiID,
}

ImGuiPlatformImeData :: ImGuiPlatformImeData_t

ImGuiPlatformMonitor_t :: struct {
	MainPos: ImVec2,
	MainSize: ImVec2,
	WorkPos: ImVec2,
	WorkSize: ImVec2,
	DpiScale: c.float,
	_pad1: [4]u8,
	PlatformHandle: rawptr,
}

ImGuiPlatformMonitor :: ImGuiPlatformMonitor_t

ImGuiSelectionBasicStorage_t :: struct {
	Size: c.int,
	PreserveOrder: c.bool,
	_pad1: [3]u8,
	UserData: rawptr,
	AdapterIndexToStorageId: proc "c" (_0: ^ImGuiSelectionBasicStorage, _1: c.int) -> ImGuiID,
	_SelectionOrder: c.int,
	_pad2: [4]u8,
	_Storage: ImGuiStorage,
}

ImGuiSelectionBasicStorage :: ImGuiSelectionBasicStorage_t

ImGuiSelectionExternalStorage_t :: struct {
	UserData: rawptr,
	AdapterSetItemSelected: proc "c" (_0: ^ImGuiSelectionExternalStorage, _1: c.int, _2: c.bool),
}

ImGuiSelectionExternalStorage :: ImGuiSelectionExternalStorage_t

ImGuiSelectionRequest_t :: struct {
	Type: ImGuiSelectionRequestType,
	Selected: c.bool,
	RangeDirection: ImS8,
	_pad1: [2]u8,
	RangeFirstItem: ImGuiSelectionUserData,
	RangeLastItem: ImGuiSelectionUserData,
}

ImGuiSelectionRequest :: ImGuiSelectionRequest_t

ImGuiSizeCallbackData_t :: struct {
	UserData: rawptr,
	Pos: ImVec2,
	CurrentSize: ImVec2,
	DesiredSize: ImVec2,
}

ImGuiSizeCallbackData :: ImGuiSizeCallbackData_t

ImGuiStorage_t :: struct {
	Data: ImVector_ImGuiStoragePair,
}

ImGuiStorage :: ImGuiStorage_t

ImGuiStoragePair_t :: struct {
	key: ImGuiID,
	_pad1: [4]u8,
	using _: struct #raw_union {
		val_i: c.int,
		val_f: c.float,
		val_p: rawptr,
	},
}

ImGuiStoragePair :: ImGuiStoragePair_t

ImGuiStyle_t :: struct {
	FontSizeBase: c.float,
	FontScaleMain: c.float,
	FontScaleDpi: c.float,
	Alpha: c.float,
	DisabledAlpha: c.float,
	WindowPadding: ImVec2,
	WindowRounding: c.float,
	WindowBorderSize: c.float,
	WindowBorderHoverPadding: c.float,
	WindowMinSize: ImVec2,
	WindowTitleAlign: ImVec2,
	WindowMenuButtonPosition: ImGuiDir,
	ChildRounding: c.float,
	ChildBorderSize: c.float,
	PopupRounding: c.float,
	PopupBorderSize: c.float,
	FramePadding: ImVec2,
	FrameRounding: c.float,
	FrameBorderSize: c.float,
	ItemSpacing: ImVec2,
	ItemInnerSpacing: ImVec2,
	CellPadding: ImVec2,
	TouchExtraPadding: ImVec2,
	IndentSpacing: c.float,
	ColumnsMinSpacing: c.float,
	ScrollbarSize: c.float,
	ScrollbarRounding: c.float,
	ScrollbarPadding: c.float,
	GrabMinSize: c.float,
	GrabRounding: c.float,
	LogSliderDeadzone: c.float,
	ImageRounding: c.float,
	ImageBorderSize: c.float,
	TabRounding: c.float,
	TabBorderSize: c.float,
	TabMinWidthBase: c.float,
	TabMinWidthShrink: c.float,
	TabCloseButtonMinWidthSelected: c.float,
	TabCloseButtonMinWidthUnselected: c.float,
	TabBarBorderSize: c.float,
	TabBarOverlineSize: c.float,
	TableAngledHeadersAngle: c.float,
	TableAngledHeadersTextAlign: ImVec2,
	TreeLinesFlags: ImGuiTreeNodeFlags,
	TreeLinesSize: c.float,
	TreeLinesRounding: c.float,
	MenuItemRounding: c.float,
	SelectableRounding: c.float,
	DragDropTargetRounding: c.float,
	DragDropTargetBorderSize: c.float,
	DragDropTargetPadding: c.float,
	ColorMarkerSize: c.float,
	ColorButtonPosition: ImGuiDir,
	ButtonTextAlign: ImVec2,
	SelectableTextAlign: ImVec2,
	InputTextCursorSize: c.float,
	SeparatorSize: c.float,
	SeparatorTextBorderSize: c.float,
	SeparatorTextAlign: ImVec2,
	SeparatorTextPadding: ImVec2,
	DisplayWindowPadding: ImVec2,
	DisplaySafeAreaPadding: ImVec2,
	DockingNodeHasCloseButton: c.bool,
	_pad1: [3]u8,
	DockingSeparatorSize: c.float,
	MouseCursorScale: c.float,
	AntiAliasedLines: c.bool,
	AntiAliasedLineEnds: c.bool,
	AntiAliasedFill: c.bool,
	_pad2: [1]u8,
	CurveTessellationMaxError: c.float,
	CircleTessellationMaxError: c.float,
	Colors: [63]ImVec4,
	HoverStationaryDelay: c.float,
	HoverDelayShort: c.float,
	HoverDelayNormal: c.float,
	HoverFlagsForTooltipMouse: ImGuiHoveredFlags,
	HoverFlagsForTooltipNav: ImGuiHoveredFlags,
	_MainScale: c.float,
	_NextFrameFontSizeBase: c.float,
	AntiAliasedLinesUseTex: c.bool,
	_pad3: [3]u8,
	CurveTessellationTol: c.float,
}

ImGuiStyle :: ImGuiStyle_t

ImGuiTableSortSpecs_t :: struct {
	Specs: ^ImGuiTableColumnSortSpecs,
	SpecsCount: c.int,
	SpecsDirty: c.bool,
	_pad1: [3]u8,
}

ImGuiTableSortSpecs :: ImGuiTableSortSpecs_t

ImGuiTableColumnSortSpecs_t :: struct {
	ColumnUserID: ImGuiID,
	ColumnIndex: ImS16,
	SortOrder: ImS16,
	SortDirection: ImGuiSortDirection,
	_pad1: [3]u8,
}

ImGuiTableColumnSortSpecs :: ImGuiTableColumnSortSpecs_t

ImGuiTextBuffer_t :: struct {
	Buf: ImVector_char,
}

ImGuiTextBuffer :: ImGuiTextBuffer_t

ImGuiTextFilter_t :: struct {
	InputBuf: [256]c.char,
	_CountExclude: c.int,
	_pad1: [4]u8,
	_Items: ImVector_ImGuiTextFilterItem,
}

ImGuiTextFilter :: ImGuiTextFilter_t

ImGuiViewport_t :: struct {
	ID: ImGuiID,
	Flags: ImGuiViewportFlags,
	Pos: ImVec2,
	Size: ImVec2,
	FramebufferScale: ImVec2,
	WorkPos: ImVec2,
	WorkSize: ImVec2,
	DpiScale: c.float,
	ParentViewportId: ImGuiID,
	ParentViewport: ^ImGuiViewport,
	DrawData: ^ImDrawData,
	RendererUserData: rawptr,
	PlatformUserData: rawptr,
	PlatformIconData: rawptr,
	PlatformHandle: rawptr,
	PlatformHandleRaw: rawptr,
	PlatformWindowCreated: c.bool,
	PlatformRequestMove: c.bool,
	PlatformRequestResize: c.bool,
	PlatformRequestClose: c.bool,
	_pad1: [4]u8,
}

ImGuiViewport :: ImGuiViewport_t

ImGuiWindowClass_t :: struct {
	ClassId: ImGuiID,
	ParentViewportId: ImGuiID,
	FocusRouteParentWindowId: ImGuiID,
	ViewportFlagsOverrideSet: ImGuiViewportFlags,
	ViewportFlagsOverrideClear: ImGuiViewportFlags,
	TabItemFlagsOverrideSet: ImGuiTabItemFlags,
	DockNodeFlagsOverrideSet: ImGuiDockNodeFlags,
	DockingAlwaysTabBar: c.bool,
	DockingAllowUnclassed: c.bool,
	_pad1: [2]u8,
	PlatformIconData: rawptr,
}

ImGuiWindowClass :: ImGuiWindowClass_t

ImGuiDir :: c.int

ImGuiKey :: c.int

ImGuiMouseSource :: c.int

ImGuiSortDirection :: ImU8

ImGuiCol :: c.int

ImGuiCond :: c.int

ImGuiDataType :: c.int

ImGuiMouseButton :: c.int

ImGuiMouseCursor :: c.int

ImGuiStyleVar :: c.int

ImGuiTableBgTarget :: c.int

ImDrawFlags :: c.int

ImDrawTextFlags :: c.int

ImFontFlags :: c.int

ImFontAtlasFlags :: c.int

ImGuiBackendFlags :: c.int

ImGuiButtonFlags :: c.int

ImGuiChildFlags :: c.int

ImGuiColorEditFlags :: c.int

ImGuiConfigFlags :: c.int

ImGuiComboFlags :: c.int

ImGuiDockNodeFlags :: c.int

ImGuiDragDropFlags :: c.int

ImGuiFocusedFlags :: c.int

ImGuiHoveredFlags :: c.int

ImGuiInputFlags :: c.int

ImGuiInputTextFlags :: c.int

ImGuiItemFlags :: c.int

ImGuiKeyChord :: c.int

ImGuiListClipperFlags :: c.int

ImGuiPopupFlags :: c.int

ImGuiMultiSelectFlags :: c.int

ImGuiSelectableFlags :: c.int

ImGuiSliderFlags :: c.int

ImGuiTabBarFlags :: c.int

ImGuiTabItemFlags :: c.int

ImGuiTableFlags :: c.int

ImGuiTableColumnFlags :: c.int

ImGuiTableRowFlags :: c.int

ImGuiTreeNodeFlags :: c.int

ImGuiViewportFlags :: c.int

ImGuiWindowFlags :: c.int

ImWchar32 :: c.uint

ImWchar16 :: c.ushort

ImWchar :: ImWchar16

ImGuiSelectionUserData :: ImS64

ImGuiInputTextCallback :: proc "c" (_0: ^ImGuiInputTextCallbackData) -> c.int

ImGuiSizeCallback :: proc "c" (_0: ^ImGuiSizeCallbackData)

ImGuiMemAllocFunc :: proc "c" (_0: c.size_t, _1: rawptr) -> rawptr

ImGuiMemFreeFunc :: proc "c" (_0: rawptr, _1: rawptr)

ImTextureID :: ImU64

ImGuiWindowFlags_ :: enum c.uint {
	ImGuiWindowFlags_None = 0,
	ImGuiWindowFlags_NoTitleBar = 1,
	ImGuiWindowFlags_NoResize = 2,
	ImGuiWindowFlags_NoMove = 4,
	ImGuiWindowFlags_NoScrollbar = 8,
	ImGuiWindowFlags_NoScrollWithMouse = 16,
	ImGuiWindowFlags_NoCollapse = 32,
	ImGuiWindowFlags_AlwaysAutoResize = 64,
	ImGuiWindowFlags_NoBackground = 128,
	ImGuiWindowFlags_NoSavedSettings = 256,
	ImGuiWindowFlags_NoMouseInputs = 512,
	ImGuiWindowFlags_MenuBar = 1024,
	ImGuiWindowFlags_HorizontalScrollbar = 2048,
	ImGuiWindowFlags_NoFocusOnAppearing = 4096,
	ImGuiWindowFlags_NoBringToFrontOnFocus = 8192,
	ImGuiWindowFlags_AlwaysVerticalScrollbar = 16384,
	ImGuiWindowFlags_AlwaysHorizontalScrollbar = 32768,
	ImGuiWindowFlags_NoNavInputs = 65536,
	ImGuiWindowFlags_NoNavFocus = 131072,
	ImGuiWindowFlags_UnsavedDocument = 262144,
	ImGuiWindowFlags_NoDocking = 524288,
	ImGuiWindowFlags_NoNav = 196608,
	ImGuiWindowFlags_NoDecoration = 43,
	ImGuiWindowFlags_NoInputs = 197120,
	ImGuiWindowFlags_DockNodeHost = 8388608,
	ImGuiWindowFlags_ChildWindow = 16777216,
	ImGuiWindowFlags_Tooltip = 33554432,
	ImGuiWindowFlags_Popup = 67108864,
	ImGuiWindowFlags_Modal = 134217728,
	ImGuiWindowFlags_ChildMenu = 268435456,
}

ImGuiChildFlags_ :: enum c.uint {
	ImGuiChildFlags_None = 0,
	ImGuiChildFlags_Borders = 1,
	ImGuiChildFlags_AlwaysUseWindowPadding = 2,
	ImGuiChildFlags_ResizeX = 4,
	ImGuiChildFlags_ResizeY = 8,
	ImGuiChildFlags_AutoResizeX = 16,
	ImGuiChildFlags_AutoResizeY = 32,
	ImGuiChildFlags_AlwaysAutoResize = 64,
	ImGuiChildFlags_FrameStyle = 128,
	ImGuiChildFlags_NavFlattened = 256,
}

ImGuiItemFlags_ :: enum c.uint {
	ImGuiItemFlags_None = 0,
	ImGuiItemFlags_NoTabStop = 1,
	ImGuiItemFlags_NoNav = 2,
	ImGuiItemFlags_NoNavDefaultFocus = 4,
	ImGuiItemFlags_ButtonRepeat = 8,
	ImGuiItemFlags_AutoClosePopups = 16,
	ImGuiItemFlags_AllowDuplicateId = 32,
	ImGuiItemFlags_Disabled = 64,
	ImGuiItemFlags_LiveEditOnInputText = 128,
	ImGuiItemFlags_LiveEditOnInputScalar = 256,
	ImGuiItemFlags_LiveEditOnInput = 384,
	ImGuiItemFlags_MixedValue = 512,
}

ImGuiInputTextFlags_ :: enum c.uint {
	ImGuiInputTextFlags_None = 0,
	ImGuiInputTextFlags_CharsDecimal = 1,
	ImGuiInputTextFlags_CharsHexadecimal = 2,
	ImGuiInputTextFlags_CharsScientific = 4,
	ImGuiInputTextFlags_CharsUppercase = 8,
	ImGuiInputTextFlags_CharsNoBlank = 16,
	ImGuiInputTextFlags_AllowTabInput = 32,
	ImGuiInputTextFlags_EnterReturnsTrue = 64,
	ImGuiInputTextFlags_EscapeClearsAll = 128,
	ImGuiInputTextFlags_CtrlEnterForNewLine = 256,
	ImGuiInputTextFlags_ReadOnly = 512,
	ImGuiInputTextFlags_Password = 1024,
	ImGuiInputTextFlags_AlwaysOverwrite = 2048,
	ImGuiInputTextFlags_AutoSelectAll = 4096,
	ImGuiInputTextFlags_ParseEmptyRefVal = 8192,
	ImGuiInputTextFlags_DisplayEmptyRefVal = 16384,
	ImGuiInputTextFlags_NoHorizontalScroll = 32768,
	ImGuiInputTextFlags_NoUndoRedo = 65536,
	ImGuiInputTextFlags_ElideLeft = 131072,
	ImGuiInputTextFlags_CallbackCompletion = 262144,
	ImGuiInputTextFlags_CallbackHistory = 524288,
	ImGuiInputTextFlags_CallbackAlways = 1048576,
	ImGuiInputTextFlags_CallbackCharFilter = 2097152,
	ImGuiInputTextFlags_CallbackResize = 4194304,
	ImGuiInputTextFlags_CallbackEdit = 8388608,
	ImGuiInputTextFlags_WordWrap = 16777216,
}

ImGuiTreeNodeFlags_ :: enum c.uint {
	ImGuiTreeNodeFlags_None = 0,
	ImGuiTreeNodeFlags_Selected = 1,
	ImGuiTreeNodeFlags_Framed = 2,
	ImGuiTreeNodeFlags_AllowOverlap = 4,
	ImGuiTreeNodeFlags_NoTreePushOnOpen = 8,
	ImGuiTreeNodeFlags_NoAutoOpenOnLog = 16,
	ImGuiTreeNodeFlags_DefaultOpen = 32,
	ImGuiTreeNodeFlags_OpenOnDoubleClick = 64,
	ImGuiTreeNodeFlags_OpenOnArrow = 128,
	ImGuiTreeNodeFlags_Leaf = 256,
	ImGuiTreeNodeFlags_Bullet = 512,
	ImGuiTreeNodeFlags_FramePadding = 1024,
	ImGuiTreeNodeFlags_SpanAvailWidth = 2048,
	ImGuiTreeNodeFlags_SpanFullWidth = 4096,
	ImGuiTreeNodeFlags_SpanLabelWidth = 8192,
	ImGuiTreeNodeFlags_SpanAllColumns = 16384,
	ImGuiTreeNodeFlags_LabelSpanAllColumns = 32768,
	ImGuiTreeNodeFlags_NavLeftJumpsToParent = 131072,
	ImGuiTreeNodeFlags_CollapsingHeader = 26,
	ImGuiTreeNodeFlags_DrawLinesNone = 262144,
	ImGuiTreeNodeFlags_DrawLinesFull = 524288,
	ImGuiTreeNodeFlags_DrawLinesToNodes = 1048576,
	ImGuiTreeNodeFlags_NavLeftJumpsBackHere = 131072,
}

ImGuiPopupFlags_ :: enum c.uint {
	ImGuiPopupFlags_None = 0,
	ImGuiPopupFlags_MouseButtonLeft = 4,
	ImGuiPopupFlags_MouseButtonRight = 8,
	ImGuiPopupFlags_MouseButtonMiddle = 12,
	ImGuiPopupFlags_NoReopen = 32,
	ImGuiPopupFlags_NoOpenOverExistingPopup = 128,
	ImGuiPopupFlags_NoOpenOverItems = 256,
	ImGuiPopupFlags_AnyPopupId = 1024,
	ImGuiPopupFlags_AnyPopupLevel = 2048,
	ImGuiPopupFlags_AnyPopup = 3072,
	ImGuiPopupFlags_MouseButtonShift_ = 2,
	ImGuiPopupFlags_MouseButtonMask_ = 12,
	ImGuiPopupFlags_InvalidMask_ = 3,
}

ImGuiSelectableFlags_ :: enum c.uint {
	ImGuiSelectableFlags_None = 0,
	ImGuiSelectableFlags_NoAutoClosePopups = 1,
	ImGuiSelectableFlags_SpanAllColumns = 2,
	ImGuiSelectableFlags_AllowDoubleClick = 4,
	ImGuiSelectableFlags_Disabled = 8,
	ImGuiSelectableFlags_AllowOverlap = 16,
	ImGuiSelectableFlags_Highlight = 32,
	ImGuiSelectableFlags_SelectOnNav = 64,
	ImGuiSelectableFlags_DontClosePopups = 1,
}

ImGuiComboFlags_ :: enum c.uint {
	ImGuiComboFlags_None = 0,
	ImGuiComboFlags_PopupAlignLeft = 1,
	ImGuiComboFlags_HeightSmall = 2,
	ImGuiComboFlags_HeightRegular = 4,
	ImGuiComboFlags_HeightLarge = 8,
	ImGuiComboFlags_HeightLargest = 16,
	ImGuiComboFlags_NoArrowButton = 32,
	ImGuiComboFlags_NoPreview = 64,
	ImGuiComboFlags_WidthFitPreview = 128,
	ImGuiComboFlags_HeightMask_ = 30,
}

ImGuiTabBarFlags_ :: enum c.uint {
	ImGuiTabBarFlags_None = 0,
	ImGuiTabBarFlags_Reorderable = 1,
	ImGuiTabBarFlags_AutoSelectNewTabs = 2,
	ImGuiTabBarFlags_TabListPopupButton = 4,
	ImGuiTabBarFlags_NoCloseWithMiddleMouseButton = 8,
	ImGuiTabBarFlags_NoTabListScrollingButtons = 16,
	ImGuiTabBarFlags_NoTooltip = 32,
	ImGuiTabBarFlags_DrawSelectedOverline = 64,
	ImGuiTabBarFlags_FittingPolicyMixed = 128,
	ImGuiTabBarFlags_FittingPolicyShrink = 256,
	ImGuiTabBarFlags_FittingPolicyScroll = 512,
	ImGuiTabBarFlags_FittingPolicyMask_ = 896,
	ImGuiTabBarFlags_FittingPolicyDefault_ = 128,
	ImGuiTabBarFlags_FittingPolicyResizeDown = 256,
}

ImGuiTabItemFlags_ :: enum c.uint {
	ImGuiTabItemFlags_None = 0,
	ImGuiTabItemFlags_UnsavedDocument = 1,
	ImGuiTabItemFlags_SetSelected = 2,
	ImGuiTabItemFlags_NoCloseWithMiddleMouseButton = 4,
	ImGuiTabItemFlags_NoPushId = 8,
	ImGuiTabItemFlags_NoTooltip = 16,
	ImGuiTabItemFlags_NoReorder = 32,
	ImGuiTabItemFlags_Leading = 64,
	ImGuiTabItemFlags_Trailing = 128,
	ImGuiTabItemFlags_NoAssumedClosure = 256,
}

ImGuiFocusedFlags_ :: enum c.uint {
	ImGuiFocusedFlags_None = 0,
	ImGuiFocusedFlags_ChildWindows = 1,
	ImGuiFocusedFlags_RootWindow = 2,
	ImGuiFocusedFlags_AnyWindow = 4,
	ImGuiFocusedFlags_NoPopupHierarchy = 8,
	ImGuiFocusedFlags_DockHierarchy = 16,
	ImGuiFocusedFlags_RootAndChildWindows = 3,
}

ImGuiHoveredFlags_ :: enum c.uint {
	ImGuiHoveredFlags_None = 0,
	ImGuiHoveredFlags_ChildWindows = 1,
	ImGuiHoveredFlags_RootWindow = 2,
	ImGuiHoveredFlags_AnyWindow = 4,
	ImGuiHoveredFlags_NoPopupHierarchy = 8,
	ImGuiHoveredFlags_DockHierarchy = 16,
	ImGuiHoveredFlags_AllowWhenBlockedByPopup = 32,
	ImGuiHoveredFlags_AllowWhenBlockedByActiveItem = 128,
	ImGuiHoveredFlags_AllowWhenOverlappedByItem = 256,
	ImGuiHoveredFlags_AllowWhenOverlappedByWindow = 512,
	ImGuiHoveredFlags_AllowWhenDisabled = 1024,
	ImGuiHoveredFlags_NoNavOverride = 2048,
	ImGuiHoveredFlags_AllowWhenOverlapped = 768,
	ImGuiHoveredFlags_RectOnly = 928,
	ImGuiHoveredFlags_RootAndChildWindows = 3,
	ImGuiHoveredFlags_ForTooltip = 4096,
	ImGuiHoveredFlags_Stationary = 8192,
	ImGuiHoveredFlags_DelayNone = 16384,
	ImGuiHoveredFlags_DelayShort = 32768,
	ImGuiHoveredFlags_DelayNormal = 65536,
	ImGuiHoveredFlags_NoSharedDelay = 131072,
}

ImGuiDockNodeFlags_ :: enum c.uint {
	ImGuiDockNodeFlags_None = 0,
	ImGuiDockNodeFlags_KeepAliveOnly = 1,
	ImGuiDockNodeFlags_NoDockingOverCentralNode = 4,
	ImGuiDockNodeFlags_PassthruCentralNode = 8,
	ImGuiDockNodeFlags_NoDockingSplit = 16,
	ImGuiDockNodeFlags_NoResize = 32,
	ImGuiDockNodeFlags_AutoHideTabBar = 64,
	ImGuiDockNodeFlags_NoUndocking = 128,
	ImGuiDockNodeFlags_NoSplit = 16,
	ImGuiDockNodeFlags_NoDockingInCentralNode = 4,
}

ImGuiDragDropFlags_ :: enum c.uint {
	ImGuiDragDropFlags_None = 0,
	ImGuiDragDropFlags_SourceNoPreviewTooltip = 1,
	ImGuiDragDropFlags_SourceNoDisableHover = 2,
	ImGuiDragDropFlags_SourceNoHoldToOpenOthers = 4,
	ImGuiDragDropFlags_SourceAllowNullID = 8,
	ImGuiDragDropFlags_SourceExtern = 16,
	ImGuiDragDropFlags_PayloadAutoExpire = 32,
	ImGuiDragDropFlags_PayloadNoCrossContext = 64,
	ImGuiDragDropFlags_PayloadNoCrossProcess = 128,
	ImGuiDragDropFlags_AcceptBeforeDelivery = 1024,
	ImGuiDragDropFlags_AcceptNoDrawDefaultRect = 2048,
	ImGuiDragDropFlags_AcceptNoPreviewTooltip = 4096,
	ImGuiDragDropFlags_AcceptDrawAsHovered = 8192,
	ImGuiDragDropFlags_AcceptPeekOnly = 3072,
}

ImGuiDataType_ :: enum c.uint {
	ImGuiDataType_S8 = 0,
	ImGuiDataType_U8 = 1,
	ImGuiDataType_S16 = 2,
	ImGuiDataType_U16 = 3,
	ImGuiDataType_S32 = 4,
	ImGuiDataType_U32 = 5,
	ImGuiDataType_S64 = 6,
	ImGuiDataType_U64 = 7,
	ImGuiDataType_Float = 8,
	ImGuiDataType_Double = 9,
	ImGuiDataType_Bool = 10,
	ImGuiDataType_String = 11,
	ImGuiDataType_COUNT = 12,
}

ImGuiDir_None :: -1

ImGuiDir_Left :: 0

ImGuiDir_Right :: 1

ImGuiDir_Up :: 2

ImGuiDir_Down :: 3

ImGuiDir_COUNT :: 4

ImGuiSortDirection_None :: 0

ImGuiSortDirection_Ascending :: 1

ImGuiSortDirection_Descending :: 2

ImGuiKey_None :: 0

ImGuiKey_NamedKey_BEGIN :: 512

ImGuiKey_Tab :: 512

ImGuiKey_LeftArrow :: 513

ImGuiKey_RightArrow :: 514

ImGuiKey_UpArrow :: 515

ImGuiKey_DownArrow :: 516

ImGuiKey_PageUp :: 517

ImGuiKey_PageDown :: 518

ImGuiKey_Home :: 519

ImGuiKey_End :: 520

ImGuiKey_Insert :: 521

ImGuiKey_Delete :: 522

ImGuiKey_Backspace :: 523

ImGuiKey_Space :: 524

ImGuiKey_Enter :: 525

ImGuiKey_Escape :: 526

ImGuiKey_LeftCtrl :: 527

ImGuiKey_LeftShift :: 528

ImGuiKey_LeftAlt :: 529

ImGuiKey_LeftSuper :: 530

ImGuiKey_RightCtrl :: 531

ImGuiKey_RightShift :: 532

ImGuiKey_RightAlt :: 533

ImGuiKey_RightSuper :: 534

ImGuiKey_Menu :: 535

ImGuiKey_0 :: 536

ImGuiKey_1 :: 537

ImGuiKey_2 :: 538

ImGuiKey_3 :: 539

ImGuiKey_4 :: 540

ImGuiKey_5 :: 541

ImGuiKey_6 :: 542

ImGuiKey_7 :: 543

ImGuiKey_8 :: 544

ImGuiKey_9 :: 545

ImGuiKey_A :: 546

ImGuiKey_B :: 547

ImGuiKey_C :: 548

ImGuiKey_D :: 549

ImGuiKey_E :: 550

ImGuiKey_F :: 551

ImGuiKey_G :: 552

ImGuiKey_H :: 553

ImGuiKey_I :: 554

ImGuiKey_J :: 555

ImGuiKey_K :: 556

ImGuiKey_L :: 557

ImGuiKey_M :: 558

ImGuiKey_N :: 559

ImGuiKey_O :: 560

ImGuiKey_P :: 561

ImGuiKey_Q :: 562

ImGuiKey_R :: 563

ImGuiKey_S :: 564

ImGuiKey_T :: 565

ImGuiKey_U :: 566

ImGuiKey_V :: 567

ImGuiKey_W :: 568

ImGuiKey_X :: 569

ImGuiKey_Y :: 570

ImGuiKey_Z :: 571

ImGuiKey_F1 :: 572

ImGuiKey_F2 :: 573

ImGuiKey_F3 :: 574

ImGuiKey_F4 :: 575

ImGuiKey_F5 :: 576

ImGuiKey_F6 :: 577

ImGuiKey_F7 :: 578

ImGuiKey_F8 :: 579

ImGuiKey_F9 :: 580

ImGuiKey_F10 :: 581

ImGuiKey_F11 :: 582

ImGuiKey_F12 :: 583

ImGuiKey_F13 :: 584

ImGuiKey_F14 :: 585

ImGuiKey_F15 :: 586

ImGuiKey_F16 :: 587

ImGuiKey_F17 :: 588

ImGuiKey_F18 :: 589

ImGuiKey_F19 :: 590

ImGuiKey_F20 :: 591

ImGuiKey_F21 :: 592

ImGuiKey_F22 :: 593

ImGuiKey_F23 :: 594

ImGuiKey_F24 :: 595

ImGuiKey_Apostrophe :: 596

ImGuiKey_Comma :: 597

ImGuiKey_Minus :: 598

ImGuiKey_Period :: 599

ImGuiKey_Slash :: 600

ImGuiKey_Semicolon :: 601

ImGuiKey_Equal :: 602

ImGuiKey_LeftBracket :: 603

ImGuiKey_Backslash :: 604

ImGuiKey_RightBracket :: 605

ImGuiKey_GraveAccent :: 606

ImGuiKey_CapsLock :: 607

ImGuiKey_ScrollLock :: 608

ImGuiKey_NumLock :: 609

ImGuiKey_PrintScreen :: 610

ImGuiKey_Pause :: 611

ImGuiKey_Keypad0 :: 612

ImGuiKey_Keypad1 :: 613

ImGuiKey_Keypad2 :: 614

ImGuiKey_Keypad3 :: 615

ImGuiKey_Keypad4 :: 616

ImGuiKey_Keypad5 :: 617

ImGuiKey_Keypad6 :: 618

ImGuiKey_Keypad7 :: 619

ImGuiKey_Keypad8 :: 620

ImGuiKey_Keypad9 :: 621

ImGuiKey_KeypadDecimal :: 622

ImGuiKey_KeypadDivide :: 623

ImGuiKey_KeypadMultiply :: 624

ImGuiKey_KeypadSubtract :: 625

ImGuiKey_KeypadAdd :: 626

ImGuiKey_KeypadEnter :: 627

ImGuiKey_KeypadEqual :: 628

ImGuiKey_AppBack :: 629

ImGuiKey_AppForward :: 630

ImGuiKey_Oem102 :: 631

ImGuiKey_GamepadStart :: 632

ImGuiKey_GamepadBack :: 633

ImGuiKey_GamepadFaceLeft :: 634

ImGuiKey_GamepadFaceRight :: 635

ImGuiKey_GamepadFaceUp :: 636

ImGuiKey_GamepadFaceDown :: 637

ImGuiKey_GamepadDpadLeft :: 638

ImGuiKey_GamepadDpadRight :: 639

ImGuiKey_GamepadDpadUp :: 640

ImGuiKey_GamepadDpadDown :: 641

ImGuiKey_GamepadL1 :: 642

ImGuiKey_GamepadR1 :: 643

ImGuiKey_GamepadL2 :: 644

ImGuiKey_GamepadR2 :: 645

ImGuiKey_GamepadL3 :: 646

ImGuiKey_GamepadR3 :: 647

ImGuiKey_GamepadLStickLeft :: 648

ImGuiKey_GamepadLStickRight :: 649

ImGuiKey_GamepadLStickUp :: 650

ImGuiKey_GamepadLStickDown :: 651

ImGuiKey_GamepadRStickLeft :: 652

ImGuiKey_GamepadRStickRight :: 653

ImGuiKey_GamepadRStickUp :: 654

ImGuiKey_GamepadRStickDown :: 655

ImGuiKey_MouseLeft :: 656

ImGuiKey_MouseRight :: 657

ImGuiKey_MouseMiddle :: 658

ImGuiKey_MouseX1 :: 659

ImGuiKey_MouseX2 :: 660

ImGuiKey_MouseWheelX :: 661

ImGuiKey_MouseWheelY :: 662

ImGuiKey_ReservedForModCtrl :: 663

ImGuiKey_ReservedForModShift :: 664

ImGuiKey_ReservedForModAlt :: 665

ImGuiKey_ReservedForModSuper :: 666

ImGuiKey_NamedKey_END :: 667

ImGuiKey_NamedKey_COUNT :: 155

ImGuiMod_None :: 0

ImGuiMod_Ctrl :: 4096

ImGuiMod_Shift :: 8192

ImGuiMod_Alt :: 16384

ImGuiMod_Super :: 32768

ImGuiMod_Mask_ :: 61440

ImGuiKey_COUNT :: 667

ImGuiMod_Shortcut :: 4096

ImGuiInputFlags_ :: enum c.uint {
	ImGuiInputFlags_None = 0,
	ImGuiInputFlags_Repeat = 1,
	ImGuiInputFlags_RouteActive = 1024,
	ImGuiInputFlags_RouteFocused = 2048,
	ImGuiInputFlags_RouteGlobal = 4096,
	ImGuiInputFlags_RouteAlways = 8192,
	ImGuiInputFlags_RouteOverFocused = 16384,
	ImGuiInputFlags_RouteOverActive = 32768,
	ImGuiInputFlags_RouteUnlessBgFocused = 65536,
	ImGuiInputFlags_RouteFromRootWindow = 131072,
	ImGuiInputFlags_Tooltip = 262144,
}

ImGuiConfigFlags_ :: enum c.uint {
	ImGuiConfigFlags_None = 0,
	ImGuiConfigFlags_NavEnableKeyboard = 1,
	ImGuiConfigFlags_NavEnableGamepad = 2,
	ImGuiConfigFlags_NoMouse = 16,
	ImGuiConfigFlags_NoMouseCursorChange = 32,
	ImGuiConfigFlags_NoKeyboard = 64,
	ImGuiConfigFlags_DockingEnable = 128,
	ImGuiConfigFlags_ViewportsEnable = 1024,
	ImGuiConfigFlags_IsSRGB = 1048576,
	ImGuiConfigFlags_IsTouchScreen = 2097152,
	ImGuiConfigFlags_NavEnableSetMousePos = 4,
	ImGuiConfigFlags_NavNoCaptureKeyboard = 8,
	ImGuiConfigFlags_DpiEnableScaleFonts = 16384,
	ImGuiConfigFlags_DpiEnableScaleViewports = 32768,
}

ImGuiBackendFlags_ :: enum c.uint {
	ImGuiBackendFlags_None = 0,
	ImGuiBackendFlags_HasGamepad = 1,
	ImGuiBackendFlags_HasMouseCursors = 2,
	ImGuiBackendFlags_HasSetMousePos = 4,
	ImGuiBackendFlags_RendererHasVtxOffset = 8,
	ImGuiBackendFlags_RendererHasTextures = 16,
	ImGuiBackendFlags_RendererHasViewports = 1024,
	ImGuiBackendFlags_PlatformHasViewports = 2048,
	ImGuiBackendFlags_HasMouseHoveredViewport = 4096,
	ImGuiBackendFlags_HasParentViewport = 8192,
}

ImGuiCol_ :: enum c.uint {
	ImGuiCol_Text = 0,
	ImGuiCol_TextDisabled = 1,
	ImGuiCol_WindowBg = 2,
	ImGuiCol_ChildBg = 3,
	ImGuiCol_PopupBg = 4,
	ImGuiCol_Border = 5,
	ImGuiCol_BorderShadow = 6,
	ImGuiCol_FrameBg = 7,
	ImGuiCol_FrameBgHovered = 8,
	ImGuiCol_FrameBgActive = 9,
	ImGuiCol_TitleBg = 10,
	ImGuiCol_TitleBgActive = 11,
	ImGuiCol_TitleBgCollapsed = 12,
	ImGuiCol_MenuBarBg = 13,
	ImGuiCol_ScrollbarBg = 14,
	ImGuiCol_ScrollbarGrab = 15,
	ImGuiCol_ScrollbarGrabHovered = 16,
	ImGuiCol_ScrollbarGrabActive = 17,
	ImGuiCol_CheckMark = 18,
	ImGuiCol_CheckboxSelectedBg = 19,
	ImGuiCol_SliderGrab = 20,
	ImGuiCol_SliderGrabActive = 21,
	ImGuiCol_Button = 22,
	ImGuiCol_ButtonHovered = 23,
	ImGuiCol_ButtonActive = 24,
	ImGuiCol_Header = 25,
	ImGuiCol_HeaderHovered = 26,
	ImGuiCol_HeaderActive = 27,
	ImGuiCol_Separator = 28,
	ImGuiCol_SeparatorHovered = 29,
	ImGuiCol_SeparatorActive = 30,
	ImGuiCol_ResizeGrip = 31,
	ImGuiCol_ResizeGripHovered = 32,
	ImGuiCol_ResizeGripActive = 33,
	ImGuiCol_InputTextCursor = 34,
	ImGuiCol_TabHovered = 35,
	ImGuiCol_Tab = 36,
	ImGuiCol_TabSelected = 37,
	ImGuiCol_TabSelectedOverline = 38,
	ImGuiCol_TabDimmed = 39,
	ImGuiCol_TabDimmedSelected = 40,
	ImGuiCol_TabDimmedSelectedOverline = 41,
	ImGuiCol_DockingPreview = 42,
	ImGuiCol_DockingEmptyBg = 43,
	ImGuiCol_PlotLines = 44,
	ImGuiCol_PlotLinesHovered = 45,
	ImGuiCol_PlotHistogram = 46,
	ImGuiCol_PlotHistogramHovered = 47,
	ImGuiCol_TableHeaderBg = 48,
	ImGuiCol_TableBorderStrong = 49,
	ImGuiCol_TableBorderLight = 50,
	ImGuiCol_TableRowBg = 51,
	ImGuiCol_TableRowBgAlt = 52,
	ImGuiCol_TextLink = 53,
	ImGuiCol_TextSelectedBg = 54,
	ImGuiCol_TreeLines = 55,
	ImGuiCol_DragDropTarget = 56,
	ImGuiCol_DragDropTargetBg = 57,
	ImGuiCol_UnsavedMarker = 58,
	ImGuiCol_NavCursor = 59,
	ImGuiCol_NavWindowingHighlight = 60,
	ImGuiCol_NavWindowingDimBg = 61,
	ImGuiCol_ModalWindowDimBg = 62,
	ImGuiCol_COUNT = 63,
	ImGuiCol_TabActive = 37,
	ImGuiCol_TabUnfocused = 39,
	ImGuiCol_TabUnfocusedActive = 40,
	ImGuiCol_NavHighlight = 59,
}

ImGuiStyleVar_ :: enum c.uint {
	ImGuiStyleVar_Alpha = 0,
	ImGuiStyleVar_DisabledAlpha = 1,
	ImGuiStyleVar_WindowPadding = 2,
	ImGuiStyleVar_WindowRounding = 3,
	ImGuiStyleVar_WindowBorderSize = 4,
	ImGuiStyleVar_WindowMinSize = 5,
	ImGuiStyleVar_WindowTitleAlign = 6,
	ImGuiStyleVar_ChildRounding = 7,
	ImGuiStyleVar_ChildBorderSize = 8,
	ImGuiStyleVar_PopupRounding = 9,
	ImGuiStyleVar_PopupBorderSize = 10,
	ImGuiStyleVar_FramePadding = 11,
	ImGuiStyleVar_FrameRounding = 12,
	ImGuiStyleVar_FrameBorderSize = 13,
	ImGuiStyleVar_ItemSpacing = 14,
	ImGuiStyleVar_ItemInnerSpacing = 15,
	ImGuiStyleVar_IndentSpacing = 16,
	ImGuiStyleVar_CellPadding = 17,
	ImGuiStyleVar_ScrollbarSize = 18,
	ImGuiStyleVar_ScrollbarRounding = 19,
	ImGuiStyleVar_ScrollbarPadding = 20,
	ImGuiStyleVar_GrabMinSize = 21,
	ImGuiStyleVar_GrabRounding = 22,
	ImGuiStyleVar_ImageRounding = 23,
	ImGuiStyleVar_ImageBorderSize = 24,
	ImGuiStyleVar_TabRounding = 25,
	ImGuiStyleVar_TabBorderSize = 26,
	ImGuiStyleVar_TabMinWidthBase = 27,
	ImGuiStyleVar_TabMinWidthShrink = 28,
	ImGuiStyleVar_TabBarBorderSize = 29,
	ImGuiStyleVar_TabBarOverlineSize = 30,
	ImGuiStyleVar_TableAngledHeadersAngle = 31,
	ImGuiStyleVar_TableAngledHeadersTextAlign = 32,
	ImGuiStyleVar_TreeLinesSize = 33,
	ImGuiStyleVar_TreeLinesRounding = 34,
	ImGuiStyleVar_MenuItemRounding = 35,
	ImGuiStyleVar_SelectableRounding = 36,
	ImGuiStyleVar_DragDropTargetRounding = 37,
	ImGuiStyleVar_ButtonTextAlign = 38,
	ImGuiStyleVar_SelectableTextAlign = 39,
	ImGuiStyleVar_SeparatorSize = 40,
	ImGuiStyleVar_SeparatorTextBorderSize = 41,
	ImGuiStyleVar_SeparatorTextAlign = 42,
	ImGuiStyleVar_SeparatorTextPadding = 43,
	ImGuiStyleVar_DockingSeparatorSize = 44,
	ImGuiStyleVar_COUNT = 45,
}

ImGuiButtonFlags_ :: enum c.uint {
	ImGuiButtonFlags_None = 0,
	ImGuiButtonFlags_MouseButtonLeft = 1,
	ImGuiButtonFlags_MouseButtonRight = 2,
	ImGuiButtonFlags_MouseButtonMiddle = 4,
	ImGuiButtonFlags_MouseButtonMask_ = 7,
	ImGuiButtonFlags_EnableNav = 8,
	ImGuiButtonFlags_AllowOverlap = 4096,
}

ImGuiColorEditFlags_ :: enum c.uint {
	ImGuiColorEditFlags_None = 0,
	ImGuiColorEditFlags_NoAlpha = 2,
	ImGuiColorEditFlags_NoPicker = 4,
	ImGuiColorEditFlags_NoOptions = 8,
	ImGuiColorEditFlags_NoSmallPreview = 16,
	ImGuiColorEditFlags_NoInputs = 32,
	ImGuiColorEditFlags_NoTooltip = 64,
	ImGuiColorEditFlags_NoLabel = 128,
	ImGuiColorEditFlags_NoSidePreview = 256,
	ImGuiColorEditFlags_NoDragDrop = 512,
	ImGuiColorEditFlags_NoBorder = 1024,
	ImGuiColorEditFlags_NoColorMarkers = 2048,
	ImGuiColorEditFlags_AlphaOpaque = 4096,
	ImGuiColorEditFlags_AlphaNoBg = 8192,
	ImGuiColorEditFlags_AlphaPreviewHalf = 16384,
	ImGuiColorEditFlags_AlphaBar = 262144,
	ImGuiColorEditFlags_HDR = 524288,
	ImGuiColorEditFlags_DisplayRGB = 1048576,
	ImGuiColorEditFlags_DisplayHSV = 2097152,
	ImGuiColorEditFlags_DisplayHex = 4194304,
	ImGuiColorEditFlags_Uint8 = 8388608,
	ImGuiColorEditFlags_Float = 16777216,
	ImGuiColorEditFlags_PickerHueBar = 33554432,
	ImGuiColorEditFlags_PickerHueWheel = 67108864,
	ImGuiColorEditFlags_PickerNoRotate = 134217728,
	ImGuiColorEditFlags_InputRGB = 268435456,
	ImGuiColorEditFlags_InputHSV = 536870912,
	ImGuiColorEditFlags_DefaultOptions_ = 311427072,
	ImGuiColorEditFlags_AlphaMask_ = 28674,
	ImGuiColorEditFlags_DisplayMask_ = 7340032,
	ImGuiColorEditFlags_DataTypeMask_ = 25165824,
	ImGuiColorEditFlags_PickerMask_ = 100663296,
	ImGuiColorEditFlags_InputMask_ = 805306368,
	ImGuiColorEditFlags_AlphaPreview = 0,
}

ImGuiSliderFlags_ :: enum c.uint {
	ImGuiSliderFlags_None = 0,
	ImGuiSliderFlags_Logarithmic = 32,
	ImGuiSliderFlags_NoRoundToFormat = 64,
	ImGuiSliderFlags_NoInput = 128,
	ImGuiSliderFlags_WrapAround = 256,
	ImGuiSliderFlags_ClampOnInput = 512,
	ImGuiSliderFlags_ClampZeroRange = 1024,
	ImGuiSliderFlags_NoSpeedTweaks = 2048,
	ImGuiSliderFlags_ColorMarkers = 4096,
	ImGuiSliderFlags_AlwaysClamp = 1536,
	ImGuiSliderFlags_InvalidMask_ = 1879048207,
}

ImGuiMouseButton_ :: enum c.uint {
	ImGuiMouseButton_Left = 0,
	ImGuiMouseButton_Right = 1,
	ImGuiMouseButton_Middle = 2,
	ImGuiMouseButton_COUNT = 5,
}

ImGuiMouseCursor_ :: enum c.int {
	ImGuiMouseCursor_None = -1,
	ImGuiMouseCursor_Arrow = 0,
	ImGuiMouseCursor_TextInput = 1,
	ImGuiMouseCursor_ResizeAll = 2,
	ImGuiMouseCursor_ResizeNS = 3,
	ImGuiMouseCursor_ResizeEW = 4,
	ImGuiMouseCursor_ResizeNESW = 5,
	ImGuiMouseCursor_ResizeNWSE = 6,
	ImGuiMouseCursor_Hand = 7,
	ImGuiMouseCursor_Wait = 8,
	ImGuiMouseCursor_Progress = 9,
	ImGuiMouseCursor_NotAllowed = 10,
	ImGuiMouseCursor_COUNT = 11,
}

ImGuiMouseSource_Mouse :: 0

ImGuiMouseSource_TouchScreen :: 1

ImGuiMouseSource_Pen :: 2

ImGuiMouseSource_COUNT :: 3

ImGuiCond_ :: enum c.uint {
	ImGuiCond_None = 0,
	ImGuiCond_Always = 1,
	ImGuiCond_Once = 2,
	ImGuiCond_FirstUseEver = 4,
	ImGuiCond_Appearing = 8,
}

ImGuiTableFlags_ :: enum c.uint {
	ImGuiTableFlags_None = 0,
	ImGuiTableFlags_Resizable = 1,
	ImGuiTableFlags_Reorderable = 2,
	ImGuiTableFlags_Hideable = 4,
	ImGuiTableFlags_Sortable = 8,
	ImGuiTableFlags_NoSavedSettings = 16,
	ImGuiTableFlags_ContextMenuInBody = 32,
	ImGuiTableFlags_RowBg = 64,
	ImGuiTableFlags_BordersInnerH = 128,
	ImGuiTableFlags_BordersOuterH = 256,
	ImGuiTableFlags_BordersInnerV = 512,
	ImGuiTableFlags_BordersOuterV = 1024,
	ImGuiTableFlags_BordersH = 384,
	ImGuiTableFlags_BordersV = 1536,
	ImGuiTableFlags_BordersInner = 640,
	ImGuiTableFlags_BordersOuter = 1280,
	ImGuiTableFlags_Borders = 1920,
	ImGuiTableFlags_NoBordersInBody = 2048,
	ImGuiTableFlags_NoBordersInBodyUntilResize = 4096,
	ImGuiTableFlags_SizingFixedFit = 8192,
	ImGuiTableFlags_SizingFixedSame = 16384,
	ImGuiTableFlags_SizingStretchProp = 24576,
	ImGuiTableFlags_SizingStretchSame = 32768,
	ImGuiTableFlags_NoHostExtendX = 65536,
	ImGuiTableFlags_NoHostExtendY = 131072,
	ImGuiTableFlags_NoKeepColumnsVisible = 262144,
	ImGuiTableFlags_PreciseWidths = 524288,
	ImGuiTableFlags_NoClip = 1048576,
	ImGuiTableFlags_PadOuterX = 2097152,
	ImGuiTableFlags_NoPadOuterX = 4194304,
	ImGuiTableFlags_NoPadInnerX = 8388608,
	ImGuiTableFlags_ScrollX = 16777216,
	ImGuiTableFlags_ScrollY = 33554432,
	ImGuiTableFlags_SortMulti = 67108864,
	ImGuiTableFlags_SortTristate = 134217728,
	ImGuiTableFlags_HighlightHoveredColumn = 268435456,
	ImGuiTableFlags_SizingMask_ = 57344,
}

ImGuiTableColumnFlags_ :: enum c.uint {
	ImGuiTableColumnFlags_None = 0,
	ImGuiTableColumnFlags_Disabled = 1,
	ImGuiTableColumnFlags_DefaultHide = 2,
	ImGuiTableColumnFlags_DefaultSort = 4,
	ImGuiTableColumnFlags_WidthStretch = 8,
	ImGuiTableColumnFlags_WidthFixed = 16,
	ImGuiTableColumnFlags_NoResize = 32,
	ImGuiTableColumnFlags_NoReorder = 64,
	ImGuiTableColumnFlags_NoHide = 128,
	ImGuiTableColumnFlags_NoClip = 256,
	ImGuiTableColumnFlags_NoSort = 512,
	ImGuiTableColumnFlags_NoSortAscending = 1024,
	ImGuiTableColumnFlags_NoSortDescending = 2048,
	ImGuiTableColumnFlags_NoHeaderLabel = 4096,
	ImGuiTableColumnFlags_NoHeaderWidth = 8192,
	ImGuiTableColumnFlags_PreferSortAscending = 16384,
	ImGuiTableColumnFlags_PreferSortDescending = 32768,
	ImGuiTableColumnFlags_IndentEnable = 65536,
	ImGuiTableColumnFlags_IndentDisable = 131072,
	ImGuiTableColumnFlags_AngledHeader = 262144,
	ImGuiTableColumnFlags_IsEnabled = 16777216,
	ImGuiTableColumnFlags_IsVisible = 33554432,
	ImGuiTableColumnFlags_IsSorted = 67108864,
	ImGuiTableColumnFlags_IsHovered = 134217728,
	ImGuiTableColumnFlags_WidthMask_ = 24,
	ImGuiTableColumnFlags_IndentMask_ = 196608,
	ImGuiTableColumnFlags_StatusMask_ = 251658240,
	ImGuiTableColumnFlags_NoDirectResize_ = 1073741824,
}

ImGuiTableRowFlags_ :: enum c.uint {
	ImGuiTableRowFlags_None = 0,
	ImGuiTableRowFlags_Headers = 1,
}

ImGuiTableBgTarget_ :: enum c.uint {
	ImGuiTableBgTarget_None = 0,
	ImGuiTableBgTarget_RowBg0 = 1,
	ImGuiTableBgTarget_RowBg1 = 2,
	ImGuiTableBgTarget_CellBg = 3,
}

ImGuiListClipperFlags_ :: enum c.uint {
	ImGuiListClipperFlags_None = 0,
	ImGuiListClipperFlags_NoSetTableRowCounters = 1,
}

ImGuiMultiSelectFlags_ :: enum c.uint {
	ImGuiMultiSelectFlags_None = 0,
	ImGuiMultiSelectFlags_SingleSelect = 1,
	ImGuiMultiSelectFlags_NoSelectAll = 2,
	ImGuiMultiSelectFlags_NoRangeSelect = 4,
	ImGuiMultiSelectFlags_NoAutoSelect = 8,
	ImGuiMultiSelectFlags_NoAutoClear = 16,
	ImGuiMultiSelectFlags_NoAutoClearOnReselect = 32,
	ImGuiMultiSelectFlags_BoxSelect1d = 64,
	ImGuiMultiSelectFlags_BoxSelect2d = 128,
	ImGuiMultiSelectFlags_BoxSelectNoScroll = 256,
	ImGuiMultiSelectFlags_ClearOnEscape = 512,
	ImGuiMultiSelectFlags_ClearOnClickVoid = 1024,
	ImGuiMultiSelectFlags_ScopeWindow = 2048,
	ImGuiMultiSelectFlags_ScopeRect = 4096,
	ImGuiMultiSelectFlags_SelectOnAuto = 8192,
	ImGuiMultiSelectFlags_SelectOnClickAlways = 16384,
	ImGuiMultiSelectFlags_SelectOnClickRelease = 32768,
	ImGuiMultiSelectFlags_NavWrapX = 65536,
	ImGuiMultiSelectFlags_NoSelectOnRightClick = 131072,
	ImGuiMultiSelectFlags_SelectOnMask_ = 57344,
	ImGuiMultiSelectFlags_CheckboxMode_ = 1048576,
	ImGuiMultiSelectFlags_SelectOnClick = 8192,
}

ImGuiSelectionRequestType :: enum c.uint {
	ImGuiSelectionRequestType_None = 0,
	ImGuiSelectionRequestType_SetAll = 1,
	ImGuiSelectionRequestType_SetRange = 2,
}

ImDrawCallback :: proc "c" (_0: ^ImDrawList, _1: ^ImDrawCmd)

ImDrawFlags_ :: enum c.int {
	ImDrawFlags_None = 0,
	ImDrawFlags_RoundTopLeft = 16,
	ImDrawFlags_RoundTopRight = 32,
	ImDrawFlags_RoundBottomLeft = 64,
	ImDrawFlags_RoundBottomRight = 128,
	ImDrawFlags_RoundNone = 256,
	ImDrawFlags_RoundAll = 240,
	ImDrawFlags_RoundTop = 48,
	ImDrawFlags_RoundBottom = 192,
	ImDrawFlags_RoundLeft = 80,
	ImDrawFlags_RoundRight = 160,
	ImDrawFlags_Closed = 512,
	ImDrawFlags_JoinMiter = 1024,
	ImDrawFlags_CapSquare = 2048,
	ImDrawFlags_AAFill = 4096,
	ImDrawFlags_AALines = 8192,
	ImDrawFlags_AALineEnds = 16384,
	ImDrawFlags_StrokeInside = 131072,
	ImDrawFlags_StrokeCenter = 262144,
	ImDrawFlags_StrokeCenterBiased = 393216,
	ImDrawFlags_StrokeOutside = 524288,
	ImDrawFlags_StrokeLegacy = 917504,
	ImDrawFlags_TextNoPixelSnap = 1048576,
	ImDrawFlags_UseTexForRoundCorners = 2097152,
	ImDrawFlags_UseVtxOffset = 4194304,
	ImDrawFlags_AllowTexForRoundCorners_ = 8388608,
	ImDrawFlags_RoundMask_ = 496,
	ImDrawFlags_AllowInPushScope_ = 8286704,
	ImDrawFlags_AllowInFrameScope_ = 16675312,
	ImDrawFlags_StrokeMask_ = 917504,
	ImDrawFlags_InvalidMask_ = -2147483633,
	ImDrawFlags_RoundCornersTopLeft = 16,
	ImDrawFlags_RoundCornersTopRight = 32,
	ImDrawFlags_RoundCornersBottomLeft = 64,
	ImDrawFlags_RoundCornersBottomRight = 128,
	ImDrawFlags_RoundCornersNone = 256,
	ImDrawFlags_RoundCornersAll = 240,
	ImDrawFlags_RoundCornersTop = 48,
	ImDrawFlags_RoundCornersBottom = 192,
	ImDrawFlags_RoundCornersLeft = 80,
	ImDrawFlags_RoundCornersRight = 160,
}

ImTextureFormat :: enum c.uint {
	ImTextureFormat_RGBA32 = 0,
	ImTextureFormat_Alpha8 = 1,
}

ImTextureStatus :: enum c.uint {
	ImTextureStatus_OK = 0,
	ImTextureStatus_Destroyed = 1,
	ImTextureStatus_WantCreate = 2,
	ImTextureStatus_WantUpdates = 3,
	ImTextureStatus_WantDestroy = 4,
}

ImFontAtlasRectId :: c.int

ImFontAtlasFlags_ :: enum c.uint {
	ImFontAtlasFlags_None = 0,
	ImFontAtlasFlags_NoPowerOfTwoHeight = 1,
	ImFontAtlasFlags_NoMouseCursors = 2,
	ImFontAtlasFlags_NoBakedLines = 4,
	ImFontAtlasFlags_NoBakedRoundCorners = 8,
}

ImFontFlags_ :: enum c.uint {
	ImFontFlags_None = 0,
	ImFontFlags_NoLoadError = 2,
	ImFontFlags_NoLoadGlyphs = 4,
	ImFontFlags_LockBakedSizes = 8,
	ImFontFlags_ImplicitRefSize = 16,
}

ImGuiViewportFlags_ :: enum c.uint {
	ImGuiViewportFlags_None = 0,
	ImGuiViewportFlags_IsPlatformWindow = 1,
	ImGuiViewportFlags_IsPlatformMonitor = 2,
	ImGuiViewportFlags_OwnedByApp = 4,
	ImGuiViewportFlags_NoDecoration = 8,
	ImGuiViewportFlags_NoTaskBarIcon = 16,
	ImGuiViewportFlags_NoFocusOnAppearing = 32,
	ImGuiViewportFlags_NoFocusOnClick = 64,
	ImGuiViewportFlags_NoInputs = 128,
	ImGuiViewportFlags_NoRendererClear = 256,
	ImGuiViewportFlags_NoAutoMerge = 512,
	ImGuiViewportFlags_TopMost = 1024,
	ImGuiViewportFlags_CanHostOtherWindows = 2048,
	ImGuiViewportFlags_IsMinimized = 4096,
	ImGuiViewportFlags_IsFocused = 8192,
}

ImDrawListFlags :: ImDrawFlags

ImDrawListFlags_ :: enum c.uint {
	ImDrawListFlags_None = 0,
	ImDrawListFlags_AntiAliasedFill = 4096,
	ImDrawListFlags_AntiAliasedLines = 8192,
	ImDrawListFlags_AntiAliasedLinesUseTex = 8192,
	ImDrawListFlags_AllowVtxOffset = 4194304,
	ImDrawListFlags_TextNoPixelSnap = 1048576,
}

ImFontAtlasCustomRect :: ImFontAtlasRect

@(default_calling_convention="c")
foreign imgui {
	ImTextureRef_GetTexID :: proc(self: ^ImTextureRef) -> ImTextureID ---
	@(link_name="igCreateContext") CreateContext :: proc(shared_font_atlas: ^ImFontAtlas) -> ^ImGuiContext ---
	@(link_name="igDestroyContext") DestroyContext :: proc(ctx: ^ImGuiContext) ---
	@(link_name="igGetCurrentContext") GetCurrentContext :: proc() -> ^ImGuiContext ---
	@(link_name="igSetCurrentContext") SetCurrentContext :: proc(ctx: ^ImGuiContext) ---
	@(link_name="igGetIO") GetIO :: proc() -> ^ImGuiIO ---
	@(link_name="igGetPlatformIO") GetPlatformIO :: proc() -> ^ImGuiPlatformIO ---
	@(link_name="igGetStyle") GetStyle :: proc() -> ^ImGuiStyle ---
	@(link_name="igNewFrame") NewFrame :: proc() ---
	@(link_name="igEndFrame") EndFrame :: proc() ---
	@(link_name="igRender") Render :: proc() ---
	@(link_name="igGetDrawData") GetDrawData :: proc() -> ^ImDrawData ---
	@(link_name="igShowDemoWindow") ShowDemoWindow :: proc(p_open: ^c.bool) ---
	@(link_name="igShowMetricsWindow") ShowMetricsWindow :: proc(p_open: ^c.bool) ---
	@(link_name="igShowDebugLogWindow") ShowDebugLogWindow :: proc(p_open: ^c.bool) ---
	@(link_name="igShowIDStackToolWindow") ShowIDStackToolWindow :: proc() ---
	@(link_name="igShowIDStackToolWindowEx") ShowIDStackToolWindowEx :: proc(p_open: ^c.bool) ---
	@(link_name="igShowAboutWindow") ShowAboutWindow :: proc(p_open: ^c.bool) ---
	@(link_name="igShowStyleEditor") ShowStyleEditor :: proc(ref: ^ImGuiStyle) ---
	@(link_name="igShowStyleSelector") ShowStyleSelector :: proc(label: cstring) -> c.bool ---
	@(link_name="igShowFontSelector") ShowFontSelector :: proc(label: cstring) ---
	@(link_name="igShowUserGuide") ShowUserGuide :: proc() ---
	@(link_name="igGetVersion") GetVersion :: proc() -> cstring ---
	@(link_name="igStyleColorsDark") StyleColorsDark :: proc(dst: ^ImGuiStyle) ---
	@(link_name="igStyleColorsLight") StyleColorsLight :: proc(dst: ^ImGuiStyle) ---
	@(link_name="igStyleColorsClassic") StyleColorsClassic :: proc(dst: ^ImGuiStyle) ---
	@(link_name="igBegin") Begin :: proc(name: cstring, p_open: ^c.bool = nil, flags: ImGuiWindowFlags = {}) -> c.bool ---
	@(link_name="igEnd") End :: proc() ---
	@(link_name="igBeginChild") BeginChild :: proc(str_id: cstring, size: ImVec2, child_flags: ImGuiChildFlags, window_flags: ImGuiWindowFlags) -> c.bool ---
	@(link_name="igBeginChildID") BeginChildID :: proc(id: ImGuiID, size: ImVec2, child_flags: ImGuiChildFlags, window_flags: ImGuiWindowFlags) -> c.bool ---
	@(link_name="igEndChild") EndChild :: proc() ---
	@(link_name="igIsWindowAppearing") IsWindowAppearing :: proc() -> c.bool ---
	@(link_name="igIsWindowCollapsed") IsWindowCollapsed :: proc() -> c.bool ---
	@(link_name="igIsWindowFocused") IsWindowFocused :: proc(flags: ImGuiFocusedFlags) -> c.bool ---
	@(link_name="igIsWindowHovered") IsWindowHovered :: proc(flags: ImGuiHoveredFlags) -> c.bool ---
	@(link_name="igGetWindowDrawList") GetWindowDrawList :: proc() -> ^ImDrawList ---
	@(link_name="igGetWindowDpiScale") GetWindowDpiScale :: proc() -> c.float ---
	@(link_name="igGetWindowPos") GetWindowPos :: proc() -> ImVec2 ---
	@(link_name="igGetWindowSize") GetWindowSize :: proc() -> ImVec2 ---
	@(link_name="igGetWindowWidth") GetWindowWidth :: proc() -> c.float ---
	@(link_name="igGetWindowHeight") GetWindowHeight :: proc() -> c.float ---
	@(link_name="igGetWindowViewport") GetWindowViewport :: proc() -> ^ImGuiViewport ---
	@(link_name="igSetNextWindowPos") SetNextWindowPos :: proc(pos: ImVec2, cond: ImGuiCond) ---
	@(link_name="igSetNextWindowPosEx") SetNextWindowPosEx :: proc(pos: ImVec2, cond: ImGuiCond, pivot: ImVec2) ---
	@(link_name="igSetNextWindowSize") SetNextWindowSize :: proc(size: ImVec2, cond: ImGuiCond) ---
	@(link_name="igSetNextWindowSizeConstraints") SetNextWindowSizeConstraints :: proc(size_min: ImVec2, size_max: ImVec2, custom_callback: ImGuiSizeCallback, custom_callback_data: rawptr) ---
	@(link_name="igSetNextWindowContentSize") SetNextWindowContentSize :: proc(size: ImVec2) ---
	@(link_name="igSetNextWindowCollapsed") SetNextWindowCollapsed :: proc(collapsed: c.bool, cond: ImGuiCond) ---
	@(link_name="igSetNextWindowFocus") SetNextWindowFocus :: proc() ---
	@(link_name="igSetNextWindowScroll") SetNextWindowScroll :: proc(scroll: ImVec2) ---
	@(link_name="igSetNextWindowBgAlpha") SetNextWindowBgAlpha :: proc(alpha: c.float) ---
	@(link_name="igSetNextWindowViewport") SetNextWindowViewport :: proc(viewport_id: ImGuiID) ---
	@(link_name="igSetWindowPos") SetWindowPos :: proc(pos: ImVec2, cond: ImGuiCond) ---
	@(link_name="igSetWindowSize") SetWindowSize :: proc(size: ImVec2, cond: ImGuiCond) ---
	@(link_name="igSetWindowCollapsed") SetWindowCollapsed :: proc(collapsed: c.bool, cond: ImGuiCond) ---
	@(link_name="igSetWindowFocus") SetWindowFocus :: proc() ---
	@(link_name="igSetWindowPosStr") SetWindowPosStr :: proc(name: cstring, pos: ImVec2, cond: ImGuiCond) ---
	@(link_name="igSetWindowSizeStr") SetWindowSizeStr :: proc(name: cstring, size: ImVec2, cond: ImGuiCond) ---
	@(link_name="igSetWindowCollapsedStr") SetWindowCollapsedStr :: proc(name: cstring, collapsed: c.bool, cond: ImGuiCond) ---
	@(link_name="igSetWindowFocusStr") SetWindowFocusStr :: proc(name: cstring) ---
	@(link_name="igGetScrollX") GetScrollX :: proc() -> c.float ---
	@(link_name="igGetScrollY") GetScrollY :: proc() -> c.float ---
	@(link_name="igSetScrollX") SetScrollX :: proc(scroll_x: c.float) ---
	@(link_name="igSetScrollY") SetScrollY :: proc(scroll_y: c.float) ---
	@(link_name="igGetScrollMaxX") GetScrollMaxX :: proc() -> c.float ---
	@(link_name="igGetScrollMaxY") GetScrollMaxY :: proc() -> c.float ---
	@(link_name="igSetScrollHereX") SetScrollHereX :: proc(center_x_ratio: c.float) ---
	@(link_name="igSetScrollHereY") SetScrollHereY :: proc(center_y_ratio: c.float) ---
	@(link_name="igSetScrollFromPosX") SetScrollFromPosX :: proc(local_x: c.float, center_x_ratio: c.float) ---
	@(link_name="igSetScrollFromPosY") SetScrollFromPosY :: proc(local_y: c.float, center_y_ratio: c.float) ---
	@(link_name="igPushFontFloat") PushFontFloat :: proc(font: ^ImFont, font_size_base_unscaled: c.float) ---
	@(link_name="igPopFont") PopFont :: proc() ---
	@(link_name="igGetFont") GetFont :: proc() -> ^ImFont ---
	@(link_name="igGetFontSize") GetFontSize :: proc() -> c.float ---
	@(link_name="igGetFontBaked") GetFontBaked :: proc() -> ^ImFontBaked ---
	@(link_name="igPushStyleColor") PushStyleColor :: proc(idx: ImGuiCol, col: ImU32) ---
	@(link_name="igPushStyleColorImVec4") PushStyleColorImVec4 :: proc(idx: ImGuiCol, col: ImVec4) ---
	@(link_name="igPopStyleColor") PopStyleColor :: proc() ---
	@(link_name="igPopStyleColorEx") PopStyleColorEx :: proc(count: c.int) ---
	@(link_name="igPushStyleVar") PushStyleVar :: proc(idx: ImGuiStyleVar, val: c.float) ---
	@(link_name="igPushStyleVarImVec2") PushStyleVarImVec2 :: proc(idx: ImGuiStyleVar, val: ImVec2) ---
	@(link_name="igPushStyleVarX") PushStyleVarX :: proc(idx: ImGuiStyleVar, val_x: c.float) ---
	@(link_name="igPushStyleVarY") PushStyleVarY :: proc(idx: ImGuiStyleVar, val_y: c.float) ---
	@(link_name="igPopStyleVar") PopStyleVar :: proc() ---
	@(link_name="igPopStyleVarEx") PopStyleVarEx :: proc(count: c.int) ---
	@(link_name="igPushItemFlag") PushItemFlag :: proc(option: ImGuiItemFlags, enabled: c.bool) ---
	@(link_name="igPopItemFlag") PopItemFlag :: proc() ---
	@(link_name="igPushItemWidth") PushItemWidth :: proc(item_width: c.float) ---
	@(link_name="igPopItemWidth") PopItemWidth :: proc() ---
	@(link_name="igSetNextItemWidth") SetNextItemWidth :: proc(item_width: c.float) ---
	@(link_name="igCalcItemWidth") CalcItemWidth :: proc() -> c.float ---
	@(link_name="igPushTextWrapPos") PushTextWrapPos :: proc(wrap_local_pos_x: c.float) ---
	@(link_name="igPopTextWrapPos") PopTextWrapPos :: proc() ---
	@(link_name="igGetFontTexUvWhitePixel") GetFontTexUvWhitePixel :: proc() -> ImVec2 ---
	@(link_name="igGetColorU32") GetColorU32 :: proc(idx: ImGuiCol) -> ImU32 ---
	@(link_name="igGetColorU32Ex") GetColorU32Ex :: proc(idx: ImGuiCol, alpha_mul: c.float) -> ImU32 ---
	@(link_name="igGetColorU32ImVec4") GetColorU32ImVec4 :: proc(col: ImVec4) -> ImU32 ---
	@(link_name="igGetColorU32ImU32") GetColorU32ImU32 :: proc(col: ImU32) -> ImU32 ---
	@(link_name="igGetColorU32ImU32Ex") GetColorU32ImU32Ex :: proc(col: ImU32, alpha_mul: c.float) -> ImU32 ---
	@(link_name="igGetStyleColorVec4") GetStyleColorVec4 :: proc(idx: ImGuiCol) -> ^ImVec4 ---
	@(link_name="igGetCursorScreenPos") GetCursorScreenPos :: proc() -> ImVec2 ---
	@(link_name="igSetCursorScreenPos") SetCursorScreenPos :: proc(pos: ImVec2) ---
	@(link_name="igGetContentRegionAvail") GetContentRegionAvail :: proc() -> ImVec2 ---
	@(link_name="igGetCursorPos") GetCursorPos :: proc() -> ImVec2 ---
	@(link_name="igGetCursorPosX") GetCursorPosX :: proc() -> c.float ---
	@(link_name="igGetCursorPosY") GetCursorPosY :: proc() -> c.float ---
	@(link_name="igSetCursorPos") SetCursorPos :: proc(local_pos: ImVec2) ---
	@(link_name="igSetCursorPosX") SetCursorPosX :: proc(local_x: c.float) ---
	@(link_name="igSetCursorPosY") SetCursorPosY :: proc(local_y: c.float) ---
	@(link_name="igGetCursorStartPos") GetCursorStartPos :: proc() -> ImVec2 ---
	@(link_name="igSeparator") Separator :: proc() ---
	@(link_name="igSameLine") SameLine :: proc() ---
	@(link_name="igSameLineEx") SameLineEx :: proc(offset_from_start_x: c.float, spacing: c.float) ---
	@(link_name="igNewLine") NewLine :: proc() ---
	@(link_name="igSpacing") Spacing :: proc() ---
	@(link_name="igDummy") Dummy :: proc(size: ImVec2) ---
	@(link_name="igIndent") Indent :: proc() ---
	@(link_name="igIndentEx") IndentEx :: proc(indent_w: c.float) ---
	@(link_name="igUnindent") Unindent :: proc() ---
	@(link_name="igUnindentEx") UnindentEx :: proc(indent_w: c.float) ---
	@(link_name="igBeginGroup") BeginGroup :: proc() ---
	@(link_name="igEndGroup") EndGroup :: proc() ---
	@(link_name="igAlignTextToFramePadding") AlignTextToFramePadding :: proc() ---
	@(link_name="igGetTextLineHeight") GetTextLineHeight :: proc() -> c.float ---
	@(link_name="igGetTextLineHeightWithSpacing") GetTextLineHeightWithSpacing :: proc() -> c.float ---
	@(link_name="igGetFrameHeight") GetFrameHeight :: proc() -> c.float ---
	@(link_name="igGetFrameHeightWithSpacing") GetFrameHeightWithSpacing :: proc() -> c.float ---
	@(link_name="igPushID") PushID :: proc(str_id: cstring) ---
	@(link_name="igPushIDStr") PushIDStr :: proc(str_id_begin: cstring, str_id_end: cstring) ---
	@(link_name="igPushIDPtr") PushIDPtr :: proc(ptr_id: rawptr) ---
	@(link_name="igPushIDInt") PushIDInt :: proc(int_id: c.int) ---
	@(link_name="igPopID") PopID :: proc() ---
	@(link_name="igGetID") GetID :: proc(str_id: cstring) -> ImGuiID ---
	@(link_name="igGetIDStr") GetIDStr :: proc(str_id_begin: cstring, str_id_end: cstring) -> ImGuiID ---
	@(link_name="igGetIDPtr") GetIDPtr :: proc(ptr_id: rawptr) -> ImGuiID ---
	@(link_name="igGetIDInt") GetIDInt :: proc(int_id: c.int) -> ImGuiID ---
	@(link_name="igTextUnformatted") TextUnformatted :: proc(text: cstring) ---
	@(link_name="igTextUnformattedEx") TextUnformattedEx :: proc(text: cstring, text_end: cstring) ---
	@(link_name="igText") Text :: proc(fmt: cstring, #c_vararg _args: ..any) ---
	@(link_name="igTextV") TextV :: proc(fmt: cstring, args: c.va_list) ---
	@(link_name="igTextColored") TextColored :: proc(col: ImVec4, fmt: cstring, #c_vararg _args: ..any) ---
	@(link_name="igTextColoredV") TextColoredV :: proc(col: ImVec4, fmt: cstring, args: c.va_list) ---
	@(link_name="igTextDisabled") TextDisabled :: proc(fmt: cstring, #c_vararg _args: ..any) ---
	@(link_name="igTextDisabledV") TextDisabledV :: proc(fmt: cstring, args: c.va_list) ---
	@(link_name="igTextWrapped") TextWrapped :: proc(fmt: cstring, #c_vararg _args: ..any) ---
	@(link_name="igTextWrappedV") TextWrappedV :: proc(fmt: cstring, args: c.va_list) ---
	@(link_name="igLabelText") LabelText :: proc(label: cstring, fmt: cstring, #c_vararg _args: ..any) ---
	@(link_name="igLabelTextV") LabelTextV :: proc(label: cstring, fmt: cstring, args: c.va_list) ---
	@(link_name="igBulletText") BulletText :: proc(fmt: cstring, #c_vararg _args: ..any) ---
	@(link_name="igBulletTextV") BulletTextV :: proc(fmt: cstring, args: c.va_list) ---
	@(link_name="igSeparatorText") SeparatorText :: proc(label: cstring) ---
	@(link_name="igButton") Button :: proc(label: cstring) -> c.bool ---
	@(link_name="igButtonEx") ButtonEx :: proc(label: cstring, size: ImVec2) -> c.bool ---
	@(link_name="igSmallButton") SmallButton :: proc(label: cstring) -> c.bool ---
	@(link_name="igInvisibleButton") InvisibleButton :: proc(str_id: cstring, size: ImVec2, flags: ImGuiButtonFlags) -> c.bool ---
	@(link_name="igArrowButton") ArrowButton :: proc(str_id: cstring, dir: ImGuiDir) -> c.bool ---
	@(link_name="igCheckbox") Checkbox :: proc(label: cstring, v: ^c.bool) -> c.bool ---
	@(link_name="igCheckboxFlagsIntPtr") CheckboxFlagsIntPtr :: proc(label: cstring, flags: ^c.int, flags_value: c.int) -> c.bool ---
	@(link_name="igCheckboxFlagsUintPtr") CheckboxFlagsUintPtr :: proc(label: cstring, flags: ^c.uint, flags_value: c.uint) -> c.bool ---
	@(link_name="igRadioButton") RadioButton :: proc(label: cstring, active: c.bool) -> c.bool ---
	@(link_name="igRadioButtonIntPtr") RadioButtonIntPtr :: proc(label: cstring, v: ^c.int, v_button: c.int) -> c.bool ---
	@(link_name="igProgressBar") ProgressBar :: proc(fraction: c.float, size_arg: ImVec2, overlay: cstring) ---
	@(link_name="igBullet") Bullet :: proc() ---
	@(link_name="igTextLink") TextLink :: proc(label: cstring) -> c.bool ---
	@(link_name="igTextLinkOpenURL") TextLinkOpenURL :: proc(label: cstring) -> c.bool ---
	@(link_name="igTextLinkOpenURLEx") TextLinkOpenURLEx :: proc(label: cstring, url: cstring) -> c.bool ---
	@(link_name="igImage") Image :: proc(tex_ref: ImTextureRef, image_size: ImVec2) ---
	@(link_name="igImageEx") ImageEx :: proc(tex_ref: ImTextureRef, image_size: ImVec2, uv0: ImVec2, uv1: ImVec2) ---
	@(link_name="igImageWithBg") ImageWithBg :: proc(tex_ref: ImTextureRef, image_size: ImVec2) ---
	@(link_name="igImageWithBgEx") ImageWithBgEx :: proc(tex_ref: ImTextureRef, image_size: ImVec2, uv0: ImVec2, uv1: ImVec2, bg_col: ImVec4, tint_col: ImVec4) ---
	@(link_name="igImageButton") ImageButton :: proc(str_id: cstring, tex_ref: ImTextureRef, image_size: ImVec2) -> c.bool ---
	@(link_name="igImageButtonEx") ImageButtonEx :: proc(str_id: cstring, tex_ref: ImTextureRef, image_size: ImVec2, uv0: ImVec2, uv1: ImVec2, bg_col: ImVec4, tint_col: ImVec4) -> c.bool ---
	@(link_name="igBeginCombo") BeginCombo :: proc(label: cstring, preview_value: cstring, flags: ImGuiComboFlags) -> c.bool ---
	@(link_name="igEndCombo") EndCombo :: proc() ---
	@(link_name="igComboChar") ComboChar :: proc(label: cstring, current_item: ^c.int, items: ^cstring, items_count: c.int) -> c.bool ---
	@(link_name="igComboCharEx") ComboCharEx :: proc(label: cstring, current_item: ^c.int, items: ^cstring, items_count: c.int, popup_max_height_in_items: c.int) -> c.bool ---
	@(link_name="igCombo") Combo :: proc(label: cstring, current_item: ^c.int, items_separated_by_zeros: cstring) -> c.bool ---
	@(link_name="igComboEx") ComboEx :: proc(label: cstring, current_item: ^c.int, items_separated_by_zeros: cstring, popup_max_height_in_items: c.int) -> c.bool ---
	@(link_name="igComboCallback") ComboCallback :: proc(label: cstring, current_item: ^c.int, getter: proc "c" (_0: rawptr, _1: c.int) -> cstring, user_data: rawptr, items_count: c.int) -> c.bool ---
	@(link_name="igComboCallbackEx") ComboCallbackEx :: proc(label: cstring, current_item: ^c.int, getter: proc "c" (_0: rawptr, _1: c.int) -> cstring, user_data: rawptr, items_count: c.int, popup_max_height_in_items: c.int) -> c.bool ---
	@(link_name="igDragFloat") DragFloat :: proc(label: cstring, v: ^c.float) -> c.bool ---
	@(link_name="igDragFloatEx") DragFloatEx :: proc(label: cstring, v: ^c.float, v_speed: c.float, v_min: c.float, v_max: c.float, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igDragFloat2") DragFloat2 :: proc(label: cstring, v: ^c.float) -> c.bool ---
	@(link_name="igDragFloat2Ex") DragFloat2Ex :: proc(label: cstring, v: ^c.float, v_speed: c.float, v_min: c.float, v_max: c.float, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igDragFloat3") DragFloat3 :: proc(label: cstring, v: ^c.float) -> c.bool ---
	@(link_name="igDragFloat3Ex") DragFloat3Ex :: proc(label: cstring, v: ^c.float, v_speed: c.float, v_min: c.float, v_max: c.float, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igDragFloat4") DragFloat4 :: proc(label: cstring, v: ^c.float) -> c.bool ---
	@(link_name="igDragFloat4Ex") DragFloat4Ex :: proc(label: cstring, v: ^c.float, v_speed: c.float, v_min: c.float, v_max: c.float, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igDragFloatRange2") DragFloatRange2 :: proc(label: cstring, v_current_min: ^c.float, v_current_max: ^c.float) -> c.bool ---
	@(link_name="igDragFloatRange2Ex") DragFloatRange2Ex :: proc(label: cstring, v_current_min: ^c.float, v_current_max: ^c.float, v_speed: c.float, v_min: c.float, v_max: c.float, format: cstring, format_max: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igDragInt") DragInt :: proc(label: cstring, v: ^c.int) -> c.bool ---
	@(link_name="igDragIntEx") DragIntEx :: proc(label: cstring, v: ^c.int, v_speed: c.float, v_min: c.int, v_max: c.int, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igDragInt2") DragInt2 :: proc(label: cstring, v: ^c.int) -> c.bool ---
	@(link_name="igDragInt2Ex") DragInt2Ex :: proc(label: cstring, v: ^c.int, v_speed: c.float, v_min: c.int, v_max: c.int, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igDragInt3") DragInt3 :: proc(label: cstring, v: ^c.int) -> c.bool ---
	@(link_name="igDragInt3Ex") DragInt3Ex :: proc(label: cstring, v: ^c.int, v_speed: c.float, v_min: c.int, v_max: c.int, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igDragInt4") DragInt4 :: proc(label: cstring, v: ^c.int) -> c.bool ---
	@(link_name="igDragInt4Ex") DragInt4Ex :: proc(label: cstring, v: ^c.int, v_speed: c.float, v_min: c.int, v_max: c.int, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igDragIntRange2") DragIntRange2 :: proc(label: cstring, v_current_min: ^c.int, v_current_max: ^c.int) -> c.bool ---
	@(link_name="igDragIntRange2Ex") DragIntRange2Ex :: proc(label: cstring, v_current_min: ^c.int, v_current_max: ^c.int, v_speed: c.float, v_min: c.int, v_max: c.int, format: cstring, format_max: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igDragScalar") DragScalar :: proc(label: cstring, data_type: ImGuiDataType, p_data: rawptr) -> c.bool ---
	@(link_name="igDragScalarEx") DragScalarEx :: proc(label: cstring, data_type: ImGuiDataType, p_data: rawptr, v_speed: c.float, p_min: rawptr, p_max: rawptr, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igDragScalarN") DragScalarN :: proc(label: cstring, data_type: ImGuiDataType, p_data: rawptr, components: c.int) -> c.bool ---
	@(link_name="igDragScalarNEx") DragScalarNEx :: proc(label: cstring, data_type: ImGuiDataType, p_data: rawptr, components: c.int, v_speed: c.float, p_min: rawptr, p_max: rawptr, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igSliderFloat") SliderFloat :: proc(label: cstring, v: ^c.float, v_min: c.float, v_max: c.float) -> c.bool ---
	@(link_name="igSliderFloatEx") SliderFloatEx :: proc(label: cstring, v: ^c.float, v_min: c.float, v_max: c.float, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igSliderFloat2") SliderFloat2 :: proc(label: cstring, v: ^c.float, v_min: c.float, v_max: c.float) -> c.bool ---
	@(link_name="igSliderFloat2Ex") SliderFloat2Ex :: proc(label: cstring, v: ^c.float, v_min: c.float, v_max: c.float, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igSliderFloat3") SliderFloat3 :: proc(label: cstring, v: [^]c.float, v_min: c.float = 0.1, v_max: c.float = 10) -> c.bool ---
	@(link_name="igSliderFloat3Ex") SliderFloat3Ex :: proc(label: cstring, v: ^c.float, v_min: c.float, v_max: c.float, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igSliderFloat4") SliderFloat4 :: proc(label: cstring, v: ^c.float, v_min: c.float, v_max: c.float) -> c.bool ---
	@(link_name="igSliderFloat4Ex") SliderFloat4Ex :: proc(label: cstring, v: ^c.float, v_min: c.float, v_max: c.float, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igSliderAngle") SliderAngle :: proc(label: cstring, v_rad: ^c.float) -> c.bool ---
	@(link_name="igSliderAngleEx") SliderAngleEx :: proc(label: cstring, v_rad: ^c.float, v_degrees_min: c.float, v_degrees_max: c.float, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igSliderInt") SliderInt :: proc(label: cstring, v: ^c.int, v_min: c.int, v_max: c.int) -> c.bool ---
	@(link_name="igSliderIntEx") SliderIntEx :: proc(label: cstring, v: ^c.int, v_min: c.int, v_max: c.int, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igSliderInt2") SliderInt2 :: proc(label: cstring, v: ^c.int, v_min: c.int, v_max: c.int) -> c.bool ---
	@(link_name="igSliderInt2Ex") SliderInt2Ex :: proc(label: cstring, v: ^c.int, v_min: c.int, v_max: c.int, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igSliderInt3") SliderInt3 :: proc(label: cstring, v: ^c.int, v_min: c.int, v_max: c.int) -> c.bool ---
	@(link_name="igSliderInt3Ex") SliderInt3Ex :: proc(label: cstring, v: ^c.int, v_min: c.int, v_max: c.int, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igSliderInt4") SliderInt4 :: proc(label: cstring, v: ^c.int, v_min: c.int, v_max: c.int) -> c.bool ---
	@(link_name="igSliderInt4Ex") SliderInt4Ex :: proc(label: cstring, v: ^c.int, v_min: c.int, v_max: c.int, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igSliderScalar") SliderScalar :: proc(label: cstring, data_type: ImGuiDataType, p_data: rawptr, p_min: rawptr, p_max: rawptr) -> c.bool ---
	@(link_name="igSliderScalarEx") SliderScalarEx :: proc(label: cstring, data_type: ImGuiDataType, p_data: rawptr, p_min: rawptr, p_max: rawptr, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igSliderScalarN") SliderScalarN :: proc(label: cstring, data_type: ImGuiDataType, p_data: rawptr, components: c.int, p_min: rawptr, p_max: rawptr) -> c.bool ---
	@(link_name="igSliderScalarNEx") SliderScalarNEx :: proc(label: cstring, data_type: ImGuiDataType, p_data: rawptr, components: c.int, p_min: rawptr, p_max: rawptr, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igVSliderFloat") VSliderFloat :: proc(label: cstring, size: ImVec2, v: ^c.float, v_min: c.float, v_max: c.float) -> c.bool ---
	@(link_name="igVSliderFloatEx") VSliderFloatEx :: proc(label: cstring, size: ImVec2, v: ^c.float, v_min: c.float, v_max: c.float, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igVSliderInt") VSliderInt :: proc(label: cstring, size: ImVec2, v: ^c.int, v_min: c.int, v_max: c.int) -> c.bool ---
	@(link_name="igVSliderIntEx") VSliderIntEx :: proc(label: cstring, size: ImVec2, v: ^c.int, v_min: c.int, v_max: c.int, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igVSliderScalar") VSliderScalar :: proc(label: cstring, size: ImVec2, data_type: ImGuiDataType, p_data: rawptr, p_min: rawptr, p_max: rawptr) -> c.bool ---
	@(link_name="igVSliderScalarEx") VSliderScalarEx :: proc(label: cstring, size: ImVec2, data_type: ImGuiDataType, p_data: rawptr, p_min: rawptr, p_max: rawptr, format: cstring, flags: ImGuiSliderFlags) -> c.bool ---
	@(link_name="igInputText") InputText :: proc(label: cstring, buf: ^c.char, buf_size: c.size_t, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igInputTextEx") InputTextEx :: proc(label: cstring, buf: ^c.char, buf_size: c.size_t, flags: ImGuiInputTextFlags, callback: ImGuiInputTextCallback, user_data: rawptr) -> c.bool ---
	@(link_name="igInputTextMultiline") InputTextMultiline :: proc(label: cstring, buf: ^c.char, buf_size: c.size_t) -> c.bool ---
	@(link_name="igInputTextMultilineEx") InputTextMultilineEx :: proc(label: cstring, buf: ^c.char, buf_size: c.size_t, size: ImVec2, flags: ImGuiInputTextFlags, callback: ImGuiInputTextCallback, user_data: rawptr) -> c.bool ---
	@(link_name="igInputTextWithHint") InputTextWithHint :: proc(label: cstring, hint: cstring, buf: ^c.char, buf_size: c.size_t, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igInputTextWithHintEx") InputTextWithHintEx :: proc(label: cstring, hint: cstring, buf: ^c.char, buf_size: c.size_t, flags: ImGuiInputTextFlags, callback: ImGuiInputTextCallback, user_data: rawptr) -> c.bool ---
	@(link_name="igInputFloat") InputFloat :: proc(label: cstring, v: ^c.float) -> c.bool ---
	@(link_name="igInputFloatEx") InputFloatEx :: proc(label: cstring, v: ^c.float, step: c.float, step_fast: c.float, format: cstring, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igInputFloat2") InputFloat2 :: proc(label: cstring, v: ^c.float) -> c.bool ---
	@(link_name="igInputFloat2Ex") InputFloat2Ex :: proc(label: cstring, v: ^c.float, format: cstring, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igInputFloat3") InputFloat3 :: proc(label: cstring, v: ^c.float) -> c.bool ---
	@(link_name="igInputFloat3Ex") InputFloat3Ex :: proc(label: cstring, v: ^c.float, format: cstring, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igInputFloat4") InputFloat4 :: proc(label: cstring, v: ^c.float) -> c.bool ---
	@(link_name="igInputFloat4Ex") InputFloat4Ex :: proc(label: cstring, v: ^c.float, format: cstring, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igInputInt") InputInt :: proc(label: cstring, v: ^c.int) -> c.bool ---
	@(link_name="igInputIntEx") InputIntEx :: proc(label: cstring, v: ^c.int, step: c.int, step_fast: c.int, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igInputInt2") InputInt2 :: proc(label: cstring, v: ^c.int, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igInputInt3") InputInt3 :: proc(label: cstring, v: ^c.int, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igInputInt4") InputInt4 :: proc(label: cstring, v: ^c.int, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igInputDouble") InputDouble :: proc(label: cstring, v: ^c.double) -> c.bool ---
	@(link_name="igInputDoubleEx") InputDoubleEx :: proc(label: cstring, v: ^c.double, step: c.double, step_fast: c.double, format: cstring, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igInputScalar") InputScalar :: proc(label: cstring, data_type: ImGuiDataType, p_data: rawptr) -> c.bool ---
	@(link_name="igInputScalarEx") InputScalarEx :: proc(label: cstring, data_type: ImGuiDataType, p_data: rawptr, p_step: rawptr, p_step_fast: rawptr, format: cstring, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igInputScalarN") InputScalarN :: proc(label: cstring, data_type: ImGuiDataType, p_data: rawptr, components: c.int) -> c.bool ---
	@(link_name="igInputScalarNEx") InputScalarNEx :: proc(label: cstring, data_type: ImGuiDataType, p_data: rawptr, components: c.int, p_step: rawptr, p_step_fast: rawptr, format: cstring, flags: ImGuiInputTextFlags) -> c.bool ---
	@(link_name="igColorEdit3") ColorEdit3 :: proc(label: cstring, col: ^c.float, flags: ImGuiColorEditFlags) -> c.bool ---
	@(link_name="igColorEdit4") ColorEdit4 :: proc(label: cstring, col: ^c.float, flags: ImGuiColorEditFlags) -> c.bool ---
	@(link_name="igColorPicker3") ColorPicker3 :: proc(label: cstring, col: ^c.float, flags: ImGuiColorEditFlags) -> c.bool ---
	@(link_name="igColorPicker4") ColorPicker4 :: proc(label: cstring, col: ^c.float, flags: ImGuiColorEditFlags, ref_col: ^c.float) -> c.bool ---
	@(link_name="igColorButton") ColorButton :: proc(desc_id: cstring, col: ImVec4, flags: ImGuiColorEditFlags) -> c.bool ---
	@(link_name="igColorButtonEx") ColorButtonEx :: proc(desc_id: cstring, col: ImVec4, flags: ImGuiColorEditFlags, size: ImVec2) -> c.bool ---
	@(link_name="igTreeNode") TreeNode :: proc(label: cstring) -> c.bool ---
	@(link_name="igTreeNodeStr") TreeNodeStr :: proc(str_id: cstring, fmt: cstring, #c_vararg _args: ..any) -> c.bool ---
	@(link_name="igTreeNodePtr") TreeNodePtr :: proc(ptr_id: rawptr, fmt: cstring, #c_vararg _args: ..any) -> c.bool ---
	@(link_name="igTreeNodeV") TreeNodeV :: proc(str_id: cstring, fmt: cstring, args: c.va_list) -> c.bool ---
	@(link_name="igTreeNodeVPtr") TreeNodeVPtr :: proc(ptr_id: rawptr, fmt: cstring, args: c.va_list) -> c.bool ---
	@(link_name="igTreeNodeEx") TreeNodeEx :: proc(label: cstring, flags: ImGuiTreeNodeFlags) -> c.bool ---
	@(link_name="igTreeNodeExStr") TreeNodeExStr :: proc(str_id: cstring, flags: ImGuiTreeNodeFlags, fmt: cstring, #c_vararg _args: ..any) -> c.bool ---
	@(link_name="igTreeNodeExPtr") TreeNodeExPtr :: proc(ptr_id: rawptr, flags: ImGuiTreeNodeFlags, fmt: cstring, #c_vararg _args: ..any) -> c.bool ---
	@(link_name="igTreeNodeExV") TreeNodeExV :: proc(str_id: cstring, flags: ImGuiTreeNodeFlags, fmt: cstring, args: c.va_list) -> c.bool ---
	@(link_name="igTreeNodeExVPtr") TreeNodeExVPtr :: proc(ptr_id: rawptr, flags: ImGuiTreeNodeFlags, fmt: cstring, args: c.va_list) -> c.bool ---
	@(link_name="igTreePush") TreePush :: proc(str_id: cstring) ---
	@(link_name="igTreePushPtr") TreePushPtr :: proc(ptr_id: rawptr) ---
	@(link_name="igTreePop") TreePop :: proc() ---
	@(link_name="igGetTreeNodeToLabelSpacing") GetTreeNodeToLabelSpacing :: proc() -> c.float ---
	@(link_name="igCollapsingHeader") CollapsingHeader :: proc(label: cstring, flags: ImGuiTreeNodeFlags) -> c.bool ---
	@(link_name="igCollapsingHeaderBoolPtr") CollapsingHeaderBoolPtr :: proc(label: cstring, p_visible: ^c.bool, flags: ImGuiTreeNodeFlags) -> c.bool ---
	@(link_name="igSetNextItemOpen") SetNextItemOpen :: proc(is_open: c.bool, cond: ImGuiCond) ---
	@(link_name="igSetNextItemStorageID") SetNextItemStorageID :: proc(storage_id: ImGuiID) ---
	@(link_name="igTreeNodeGetOpen") TreeNodeGetOpen :: proc(storage_id: ImGuiID) -> c.bool ---
	@(link_name="igSelectable") Selectable :: proc(label: cstring) -> c.bool ---
	@(link_name="igSelectableEx") SelectableEx :: proc(label: cstring, selected: c.bool, flags: ImGuiSelectableFlags, size: ImVec2) -> c.bool ---
	@(link_name="igSelectableBoolPtr") SelectableBoolPtr :: proc(label: cstring, p_selected: ^c.bool, flags: ImGuiSelectableFlags) -> c.bool ---
	@(link_name="igSelectableBoolPtrEx") SelectableBoolPtrEx :: proc(label: cstring, p_selected: ^c.bool, flags: ImGuiSelectableFlags, size: ImVec2) -> c.bool ---
	@(link_name="igBeginMultiSelect") BeginMultiSelect :: proc(flags: ImGuiMultiSelectFlags) -> ^ImGuiMultiSelectIO ---
	@(link_name="igBeginMultiSelectEx") BeginMultiSelectEx :: proc(flags: ImGuiMultiSelectFlags, selection_size: c.int, items_count: c.int) -> ^ImGuiMultiSelectIO ---
	@(link_name="igEndMultiSelect") EndMultiSelect :: proc() -> ^ImGuiMultiSelectIO ---
	@(link_name="igSetNextItemSelectionUserData") SetNextItemSelectionUserData :: proc(selection_user_data: ImGuiSelectionUserData) ---
	@(link_name="igIsItemToggledSelection") IsItemToggledSelection :: proc() -> c.bool ---
	@(link_name="igBeginListBox") BeginListBox :: proc(label: cstring, size: ImVec2) -> c.bool ---
	@(link_name="igEndListBox") EndListBox :: proc() ---
	@(link_name="igListBox") ListBox :: proc(label: cstring, current_item: ^c.int, items: ^cstring, items_count: c.int, height_in_items: c.int) -> c.bool ---
	@(link_name="igListBoxCallback") ListBoxCallback :: proc(label: cstring, current_item: ^c.int, getter: proc "c" (_0: rawptr, _1: c.int) -> cstring, user_data: rawptr, items_count: c.int) -> c.bool ---
	@(link_name="igListBoxCallbackEx") ListBoxCallbackEx :: proc(label: cstring, current_item: ^c.int, getter: proc "c" (_0: rawptr, _1: c.int) -> cstring, user_data: rawptr, items_count: c.int, height_in_items: c.int) -> c.bool ---
	@(link_name="igPlotLines") PlotLines :: proc(label: cstring, values: ^c.float, values_count: c.int) ---
	@(link_name="igPlotLinesEx") PlotLinesEx :: proc(label: cstring, values: ^c.float, values_count: c.int, values_offset: c.int, overlay_text: cstring, scale_min: c.float, scale_max: c.float, graph_size: ImVec2, stride: c.int) ---
	@(link_name="igPlotLinesCallback") PlotLinesCallback :: proc(label: cstring, values_getter: proc "c" (_0: rawptr, _1: c.int) -> c.float, data: rawptr, values_count: c.int) ---
	@(link_name="igPlotLinesCallbackEx") PlotLinesCallbackEx :: proc(label: cstring, values_getter: proc "c" (_0: rawptr, _1: c.int) -> c.float, data: rawptr, values_count: c.int, values_offset: c.int, overlay_text: cstring, scale_min: c.float, scale_max: c.float, graph_size: ImVec2) ---
	@(link_name="igPlotHistogram") PlotHistogram :: proc(label: cstring, values: ^c.float, values_count: c.int) ---
	@(link_name="igPlotHistogramEx") PlotHistogramEx :: proc(label: cstring, values: ^c.float, values_count: c.int, values_offset: c.int, overlay_text: cstring, scale_min: c.float, scale_max: c.float, graph_size: ImVec2, stride: c.int) ---
	@(link_name="igPlotHistogramCallback") PlotHistogramCallback :: proc(label: cstring, values_getter: proc "c" (_0: rawptr, _1: c.int) -> c.float, data: rawptr, values_count: c.int) ---
	@(link_name="igPlotHistogramCallbackEx") PlotHistogramCallbackEx :: proc(label: cstring, values_getter: proc "c" (_0: rawptr, _1: c.int) -> c.float, data: rawptr, values_count: c.int, values_offset: c.int, overlay_text: cstring, scale_min: c.float, scale_max: c.float, graph_size: ImVec2) ---
	@(link_name="igBeginMenuBar") BeginMenuBar :: proc() -> c.bool ---
	@(link_name="igEndMenuBar") EndMenuBar :: proc() ---
	@(link_name="igBeginMainMenuBar") BeginMainMenuBar :: proc() -> c.bool ---
	@(link_name="igEndMainMenuBar") EndMainMenuBar :: proc() ---
	@(link_name="igBeginMenu") BeginMenu :: proc(label: cstring) -> c.bool ---
	@(link_name="igBeginMenuEx") BeginMenuEx :: proc(label: cstring, enabled: c.bool) -> c.bool ---
	@(link_name="igEndMenu") EndMenu :: proc() ---
	@(link_name="igMenuItem") MenuItem :: proc(label: cstring) -> c.bool ---
	@(link_name="igMenuItemEx") MenuItemEx :: proc(label: cstring, shortcut: cstring, selected: c.bool, enabled: c.bool) -> c.bool ---
	@(link_name="igMenuItemBoolPtr") MenuItemBoolPtr :: proc(label: cstring, shortcut: cstring, p_selected: ^c.bool, enabled: c.bool) -> c.bool ---
	@(link_name="igBeginTooltip") BeginTooltip :: proc() -> c.bool ---
	@(link_name="igEndTooltip") EndTooltip :: proc() ---
	@(link_name="igSetTooltip") SetTooltip :: proc(fmt: cstring, #c_vararg _args: ..any) ---
	@(link_name="igSetTooltipV") SetTooltipV :: proc(fmt: cstring, args: c.va_list) ---
	@(link_name="igBeginItemTooltip") BeginItemTooltip :: proc() -> c.bool ---
	@(link_name="igSetItemTooltip") SetItemTooltip :: proc(fmt: cstring, #c_vararg _args: ..any) ---
	@(link_name="igSetItemTooltipV") SetItemTooltipV :: proc(fmt: cstring, args: c.va_list) ---
	@(link_name="igBeginPopup") BeginPopup :: proc(str_id: cstring, flags: ImGuiWindowFlags) -> c.bool ---
	@(link_name="igBeginPopupModal") BeginPopupModal :: proc(name: cstring, p_open: ^c.bool, flags: ImGuiWindowFlags) -> c.bool ---
	@(link_name="igEndPopup") EndPopup :: proc() ---
	@(link_name="igOpenPopup") OpenPopup :: proc(str_id: cstring, popup_flags: ImGuiPopupFlags) -> c.bool ---
	@(link_name="igOpenPopupID") OpenPopupID :: proc(id: ImGuiID, popup_flags: ImGuiPopupFlags) -> c.bool ---
	@(link_name="igOpenPopupOnItemClick") OpenPopupOnItemClick :: proc(str_id: cstring, popup_flags: ImGuiPopupFlags) -> c.bool ---
	@(link_name="igCloseCurrentPopup") CloseCurrentPopup :: proc() ---
	@(link_name="igBeginPopupContextItem") BeginPopupContextItem :: proc() -> c.bool ---
	@(link_name="igBeginPopupContextItemEx") BeginPopupContextItemEx :: proc(str_id: cstring, popup_flags: ImGuiPopupFlags) -> c.bool ---
	@(link_name="igBeginPopupContextWindow") BeginPopupContextWindow :: proc() -> c.bool ---
	@(link_name="igBeginPopupContextWindowEx") BeginPopupContextWindowEx :: proc(str_id: cstring, popup_flags: ImGuiPopupFlags) -> c.bool ---
	@(link_name="igBeginPopupContextVoid") BeginPopupContextVoid :: proc() -> c.bool ---
	@(link_name="igBeginPopupContextVoidEx") BeginPopupContextVoidEx :: proc(str_id: cstring, popup_flags: ImGuiPopupFlags) -> c.bool ---
	@(link_name="igIsPopupOpen") IsPopupOpen :: proc(str_id: cstring, flags: ImGuiPopupFlags) -> c.bool ---
	@(link_name="igBeginTable") BeginTable :: proc(str_id: cstring, columns: c.int, flags: ImGuiTableFlags) -> c.bool ---
	@(link_name="igBeginTableEx") BeginTableEx :: proc(str_id: cstring, columns: c.int, flags: ImGuiTableFlags, outer_size: ImVec2, inner_width: c.float) -> c.bool ---
	@(link_name="igEndTable") EndTable :: proc() ---
	@(link_name="igTableNextRow") TableNextRow :: proc() ---
	@(link_name="igTableNextRowEx") TableNextRowEx :: proc(row_flags: ImGuiTableRowFlags, min_row_height: c.float) ---
	@(link_name="igTableNextColumn") TableNextColumn :: proc() -> c.bool ---
	@(link_name="igTableSetColumnIndex") TableSetColumnIndex :: proc(column_n: c.int) -> c.bool ---
	@(link_name="igTableSetupColumn") TableSetupColumn :: proc(label: cstring, flags: ImGuiTableColumnFlags) ---
	@(link_name="igTableSetupColumnEx") TableSetupColumnEx :: proc(label: cstring, flags: ImGuiTableColumnFlags, init_width_or_weight: c.float, user_data: ImGuiID) ---
	@(link_name="igTableSetupScrollFreeze") TableSetupScrollFreeze :: proc(cols: c.int, rows: c.int) ---
	@(link_name="igTableHeader") TableHeader :: proc(label: cstring) ---
	@(link_name="igTableHeadersRow") TableHeadersRow :: proc() ---
	@(link_name="igTableAngledHeadersRow") TableAngledHeadersRow :: proc() ---
	@(link_name="igTableGetSortSpecs") TableGetSortSpecs :: proc() -> ^ImGuiTableSortSpecs ---
	@(link_name="igTableGetColumnCount") TableGetColumnCount :: proc() -> c.int ---
	@(link_name="igTableGetColumnIndex") TableGetColumnIndex :: proc() -> c.int ---
	@(link_name="igTableGetRowIndex") TableGetRowIndex :: proc() -> c.int ---
	@(link_name="igTableGetColumnName") TableGetColumnName :: proc(column_n: c.int) -> cstring ---
	@(link_name="igTableGetColumnFlags") TableGetColumnFlags :: proc(column_n: c.int) -> ImGuiTableColumnFlags ---
	@(link_name="igTableSetColumnEnabled") TableSetColumnEnabled :: proc(column_n: c.int, v: c.bool) ---
	@(link_name="igTableGetHoveredColumn") TableGetHoveredColumn :: proc() -> c.int ---
	@(link_name="igTableSetBgColor") TableSetBgColor :: proc(target: ImGuiTableBgTarget, color: ImU32, column_n: c.int) ---
	@(link_name="igColumns") Columns :: proc() ---
	@(link_name="igColumnsEx") ColumnsEx :: proc(count: c.int, id: cstring, borders: c.bool) ---
	@(link_name="igNextColumn") NextColumn :: proc() ---
	@(link_name="igGetColumnIndex") GetColumnIndex :: proc() -> c.int ---
	@(link_name="igGetColumnWidth") GetColumnWidth :: proc(column_index: c.int) -> c.float ---
	@(link_name="igSetColumnWidth") SetColumnWidth :: proc(column_index: c.int, width: c.float) ---
	@(link_name="igGetColumnOffset") GetColumnOffset :: proc(column_index: c.int) -> c.float ---
	@(link_name="igSetColumnOffset") SetColumnOffset :: proc(column_index: c.int, offset_x: c.float) ---
	@(link_name="igGetColumnsCount") GetColumnsCount :: proc() -> c.int ---
	@(link_name="igBeginTabBar") BeginTabBar :: proc(str_id: cstring, flags: ImGuiTabBarFlags) -> c.bool ---
	@(link_name="igEndTabBar") EndTabBar :: proc() ---
	@(link_name="igBeginTabItem") BeginTabItem :: proc(label: cstring, p_open: ^c.bool, flags: ImGuiTabItemFlags) -> c.bool ---
	@(link_name="igEndTabItem") EndTabItem :: proc() ---
	@(link_name="igTabItemButton") TabItemButton :: proc(label: cstring, flags: ImGuiTabItemFlags) -> c.bool ---
	@(link_name="igSetTabItemClosed") SetTabItemClosed :: proc(tab_or_docked_window_label: cstring) ---
	@(link_name="igDockSpace") DockSpace :: proc(dockspace_id: ImGuiID) -> ImGuiID ---
	@(link_name="igDockSpaceEx") DockSpaceEx :: proc(dockspace_id: ImGuiID, size: ImVec2, flags: ImGuiDockNodeFlags, window_class: ^ImGuiWindowClass) -> ImGuiID ---
	@(link_name="igDockSpaceOverViewport") DockSpaceOverViewport :: proc() -> ImGuiID ---
	@(link_name="igDockSpaceOverViewportEx") DockSpaceOverViewportEx :: proc(dockspace_id: ImGuiID, viewport: ^ImGuiViewport, flags: ImGuiDockNodeFlags, window_class: ^ImGuiWindowClass) -> ImGuiID ---
	@(link_name="igSetNextWindowDockID") SetNextWindowDockID :: proc(dock_id: ImGuiID, cond: ImGuiCond) ---
	@(link_name="igSetNextWindowClass") SetNextWindowClass :: proc(window_class: ^ImGuiWindowClass) ---
	@(link_name="igGetWindowDockID") GetWindowDockID :: proc() -> ImGuiID ---
	@(link_name="igIsWindowDocked") IsWindowDocked :: proc() -> c.bool ---
	@(link_name="igLogToTTY") LogToTTY :: proc(auto_open_depth: c.int) ---
	@(link_name="igLogToFile") LogToFile :: proc(auto_open_depth: c.int, filename: cstring) ---
	@(link_name="igLogToClipboard") LogToClipboard :: proc(auto_open_depth: c.int) ---
	@(link_name="igLogFinish") LogFinish :: proc() ---
	@(link_name="igLogButtons") LogButtons :: proc() ---
	@(link_name="igLogText") LogText :: proc(fmt: cstring, #c_vararg _args: ..any) ---
	@(link_name="igLogTextV") LogTextV :: proc(fmt: cstring, args: c.va_list) ---
	@(link_name="igBeginDragDropSource") BeginDragDropSource :: proc(flags: ImGuiDragDropFlags) -> c.bool ---
	@(link_name="igSetDragDropPayload") SetDragDropPayload :: proc(type: cstring, data: rawptr, sz: c.size_t, cond: ImGuiCond) -> c.bool ---
	@(link_name="igEndDragDropSource") EndDragDropSource :: proc() ---
	@(link_name="igBeginDragDropTarget") BeginDragDropTarget :: proc() -> c.bool ---
	@(link_name="igAcceptDragDropPayload") AcceptDragDropPayload :: proc(type: cstring, flags: ImGuiDragDropFlags) -> ^ImGuiPayload ---
	@(link_name="igEndDragDropTarget") EndDragDropTarget :: proc() ---
	@(link_name="igGetDragDropPayload") GetDragDropPayload :: proc() -> ^ImGuiPayload ---
	@(link_name="igBeginDisabled") BeginDisabled :: proc(disabled: c.bool) ---
	@(link_name="igEndDisabled") EndDisabled :: proc() ---
	@(link_name="igPushClipRect") PushClipRect :: proc(clip_rect_min: ImVec2, clip_rect_max: ImVec2, intersect_with_current_clip_rect: c.bool) ---
	@(link_name="igPopClipRect") PopClipRect :: proc() ---
	@(link_name="igSetItemDefaultFocus") SetItemDefaultFocus :: proc() ---
	@(link_name="igSetKeyboardFocusHere") SetKeyboardFocusHere :: proc() ---
	@(link_name="igSetKeyboardFocusHereEx") SetKeyboardFocusHereEx :: proc(offset: c.int) ---
	@(link_name="igSetNavCursorVisible") SetNavCursorVisible :: proc(visible: c.bool) ---
	@(link_name="igSetNextItemAllowOverlap") SetNextItemAllowOverlap :: proc() ---
	@(link_name="igIsItemHovered") IsItemHovered :: proc(flags: ImGuiHoveredFlags) -> c.bool ---
	@(link_name="igIsItemActive") IsItemActive :: proc() -> c.bool ---
	@(link_name="igIsItemFocused") IsItemFocused :: proc() -> c.bool ---
	@(link_name="igIsItemClicked") IsItemClicked :: proc() -> c.bool ---
	@(link_name="igIsItemClickedEx") IsItemClickedEx :: proc(mouse_button: ImGuiMouseButton) -> c.bool ---
	@(link_name="igIsItemVisible") IsItemVisible :: proc() -> c.bool ---
	@(link_name="igIsItemEdited") IsItemEdited :: proc() -> c.bool ---
	@(link_name="igIsItemActivated") IsItemActivated :: proc() -> c.bool ---
	@(link_name="igIsItemDeactivated") IsItemDeactivated :: proc() -> c.bool ---
	@(link_name="igIsItemDeactivatedAfterEdit") IsItemDeactivatedAfterEdit :: proc() -> c.bool ---
	@(link_name="igIsItemToggledOpen") IsItemToggledOpen :: proc() -> c.bool ---
	@(link_name="igIsAnyItemHovered") IsAnyItemHovered :: proc() -> c.bool ---
	@(link_name="igIsAnyItemActive") IsAnyItemActive :: proc() -> c.bool ---
	@(link_name="igIsAnyItemFocused") IsAnyItemFocused :: proc() -> c.bool ---
	@(link_name="igGetItemID") GetItemID :: proc() -> ImGuiID ---
	@(link_name="igGetItemRectMin") GetItemRectMin :: proc() -> ImVec2 ---
	@(link_name="igGetItemRectMax") GetItemRectMax :: proc() -> ImVec2 ---
	@(link_name="igGetItemRectSize") GetItemRectSize :: proc() -> ImVec2 ---
	@(link_name="igGetItemFlags") GetItemFlags :: proc() -> ImGuiItemFlags ---
	@(link_name="igGetItemClickedCountWithSingleClickDelay") GetItemClickedCountWithSingleClickDelay :: proc() -> c.int ---
	@(link_name="igGetItemClickedCountWithSingleClickDelayEx") GetItemClickedCountWithSingleClickDelayEx :: proc(mouse_button: ImGuiMouseButton, delay: c.float) -> c.int ---
	@(link_name="igGetMainViewport") GetMainViewport :: proc() -> ^ImGuiViewport ---
	@(link_name="igGetBackgroundDrawList") GetBackgroundDrawList :: proc() -> ^ImDrawList ---
	@(link_name="igGetBackgroundDrawListEx") GetBackgroundDrawListEx :: proc(viewport: ^ImGuiViewport) -> ^ImDrawList ---
	@(link_name="igGetForegroundDrawList") GetForegroundDrawList :: proc() -> ^ImDrawList ---
	@(link_name="igGetForegroundDrawListEx") GetForegroundDrawListEx :: proc(viewport: ^ImGuiViewport) -> ^ImDrawList ---
	@(link_name="igIsRectVisibleBySize") IsRectVisibleBySize :: proc(size: ImVec2) -> c.bool ---
	@(link_name="igIsRectVisible") IsRectVisible :: proc(rect_min: ImVec2, rect_max: ImVec2) -> c.bool ---
	@(link_name="igGetTime") GetTime :: proc() -> c.double ---
	@(link_name="igGetFrameCount") GetFrameCount :: proc() -> c.int ---
	@(link_name="igGetDrawListSharedData") GetDrawListSharedData :: proc() -> ^ImDrawListSharedData ---
	@(link_name="igGetStyleColorName") GetStyleColorName :: proc(idx: ImGuiCol) -> cstring ---
	@(link_name="igSetStateStorage") SetStateStorage :: proc(storage: ^ImGuiStorage) ---
	@(link_name="igGetStateStorage") GetStateStorage :: proc() -> ^ImGuiStorage ---
	@(link_name="igCalcTextSize") CalcTextSize :: proc(text: cstring) -> ImVec2 ---
	@(link_name="igCalcTextSizeEx") CalcTextSizeEx :: proc(text: cstring, text_end: cstring, hide_text_after_double_hash: c.bool, wrap_width: c.float) -> ImVec2 ---
	@(link_name="igColorConvertU32ToFloat4") ColorConvertU32ToFloat4 :: proc(in_: ImU32) -> ImVec4 ---
	@(link_name="igColorConvertFloat4ToU32") ColorConvertFloat4ToU32 :: proc(in_: ImVec4) -> ImU32 ---
	@(link_name="igColorConvertRGBtoHSV") ColorConvertRGBtoHSV :: proc(r: c.float, g: c.float, b: c.float, out_h: ^c.float, out_s: ^c.float, out_v: ^c.float) ---
	@(link_name="igColorConvertHSVtoRGB") ColorConvertHSVtoRGB :: proc(h: c.float, s: c.float, v: c.float, out_r: ^c.float, out_g: ^c.float, out_b: ^c.float) ---
	@(link_name="igIsKeyDown") IsKeyDown :: proc(key: ImGuiKey) -> c.bool ---
	@(link_name="igIsKeyPressed") IsKeyPressed :: proc(key: ImGuiKey) -> c.bool ---
	@(link_name="igIsKeyPressedEx") IsKeyPressedEx :: proc(key: ImGuiKey, repeat: c.bool) -> c.bool ---
	@(link_name="igIsKeyReleased") IsKeyReleased :: proc(key: ImGuiKey) -> c.bool ---
	@(link_name="igIsKeyChordPressed") IsKeyChordPressed :: proc(key_chord: ImGuiKeyChord) -> c.bool ---
	@(link_name="igGetKeyPressedAmount") GetKeyPressedAmount :: proc(key: ImGuiKey, repeat_delay: c.float, rate: c.float) -> c.int ---
	@(link_name="igGetKeyName") GetKeyName :: proc(key: ImGuiKey) -> cstring ---
	@(link_name="igSetNextFrameWantCaptureKeyboard") SetNextFrameWantCaptureKeyboard :: proc(want_capture_keyboard: c.bool) ---
	@(link_name="igShortcut") Shortcut :: proc(key_chord: ImGuiKeyChord, flags: ImGuiInputFlags) -> c.bool ---
	@(link_name="igSetNextItemShortcut") SetNextItemShortcut :: proc(key_chord: ImGuiKeyChord, flags: ImGuiInputFlags) ---
	@(link_name="igSetItemKeyOwner") SetItemKeyOwner :: proc(key: ImGuiKey) -> c.bool ---
	@(link_name="igIsMouseDown") IsMouseDown :: proc(button: ImGuiMouseButton) -> c.bool ---
	@(link_name="igIsMouseClicked") IsMouseClicked :: proc(button: ImGuiMouseButton) -> c.bool ---
	@(link_name="igIsMouseClickedEx") IsMouseClickedEx :: proc(button: ImGuiMouseButton, repeat: c.bool) -> c.bool ---
	@(link_name="igIsMouseReleased") IsMouseReleased :: proc(button: ImGuiMouseButton) -> c.bool ---
	@(link_name="igIsMouseDoubleClicked") IsMouseDoubleClicked :: proc(button: ImGuiMouseButton) -> c.bool ---
	@(link_name="igIsMouseReleasedWithDelay") IsMouseReleasedWithDelay :: proc(button: ImGuiMouseButton) -> c.bool ---
	@(link_name="igIsMouseReleasedWithDelayEx") IsMouseReleasedWithDelayEx :: proc(button: ImGuiMouseButton, delay: c.float) -> c.bool ---
	@(link_name="igGetMouseClickedCount") GetMouseClickedCount :: proc(button: ImGuiMouseButton) -> c.int ---
	@(link_name="igIsMouseHoveringRect") IsMouseHoveringRect :: proc(r_min: ImVec2, r_max: ImVec2) -> c.bool ---
	@(link_name="igIsMouseHoveringRectEx") IsMouseHoveringRectEx :: proc(r_min: ImVec2, r_max: ImVec2, clip: c.bool) -> c.bool ---
	@(link_name="igIsMousePosValid") IsMousePosValid :: proc(mouse_pos: ^ImVec2) -> c.bool ---
	@(link_name="igIsAnyMouseDown") IsAnyMouseDown :: proc() -> c.bool ---
	@(link_name="igGetMousePos") GetMousePos :: proc() -> ImVec2 ---
	@(link_name="igGetMousePosOnOpeningCurrentPopup") GetMousePosOnOpeningCurrentPopup :: proc() -> ImVec2 ---
	@(link_name="igIsMouseDragging") IsMouseDragging :: proc(button: ImGuiMouseButton, lock_threshold: c.float) -> c.bool ---
	@(link_name="igGetMouseDragDelta") GetMouseDragDelta :: proc(button: ImGuiMouseButton, lock_threshold: c.float) -> ImVec2 ---
	@(link_name="igResetMouseDragDelta") ResetMouseDragDelta :: proc() ---
	@(link_name="igResetMouseDragDeltaEx") ResetMouseDragDeltaEx :: proc(button: ImGuiMouseButton) ---
	@(link_name="igGetMouseCursor") GetMouseCursor :: proc() -> ImGuiMouseCursor ---
	@(link_name="igSetMouseCursor") SetMouseCursor :: proc(cursor_type: ImGuiMouseCursor) ---
	@(link_name="igSetNextFrameWantCaptureMouse") SetNextFrameWantCaptureMouse :: proc(want_capture_mouse: c.bool) ---
	@(link_name="igGetClipboardText") GetClipboardText :: proc() -> cstring ---
	@(link_name="igSetClipboardText") SetClipboardText :: proc(text: cstring) ---
	@(link_name="igLoadIniSettingsFromDisk") LoadIniSettingsFromDisk :: proc(ini_filename: cstring) ---
	@(link_name="igLoadIniSettingsFromMemory") LoadIniSettingsFromMemory :: proc(ini_data: cstring, ini_size: c.size_t) ---
	@(link_name="igSaveIniSettingsToDisk") SaveIniSettingsToDisk :: proc(ini_filename: cstring) ---
	@(link_name="igSaveIniSettingsToMemory") SaveIniSettingsToMemory :: proc(out_ini_size: ^c.size_t) -> cstring ---
	@(link_name="igDebugTextEncoding") DebugTextEncoding :: proc(text: cstring) ---
	@(link_name="igDebugFlashStyleColor") DebugFlashStyleColor :: proc(idx: ImGuiCol) ---
	@(link_name="igDebugStartItemPicker") DebugStartItemPicker :: proc() ---
	@(link_name="igDebugCheckVersionAndDataLayout") DebugCheckVersionAndDataLayout :: proc(version_str: cstring, sz_io: c.size_t, sz_style: c.size_t, sz_vec2: c.size_t, sz_vec4: c.size_t, sz_drawvert: c.size_t, sz_drawidx: c.size_t) -> c.bool ---
	@(link_name="igDebugLog") DebugLog :: proc(fmt: cstring, #c_vararg _args: ..any) ---
	@(link_name="igDebugLogV") DebugLogV :: proc(fmt: cstring, args: c.va_list) ---
	@(link_name="igSetAllocatorFunctions") SetAllocatorFunctions :: proc(alloc_func: ImGuiMemAllocFunc, free_func: ImGuiMemFreeFunc, user_data: rawptr) ---
	@(link_name="igGetAllocatorFunctions") GetAllocatorFunctions :: proc(p_alloc_func: ^ImGuiMemAllocFunc, p_free_func: ^ImGuiMemFreeFunc, p_user_data: ^rawptr) ---
	@(link_name="igMemAlloc") MemAlloc :: proc(size: c.size_t) -> rawptr ---
	@(link_name="igMemFree") MemFree :: proc(ptr: rawptr) ---
	@(link_name="igUpdatePlatformWindows") UpdatePlatformWindows :: proc() ---
	@(link_name="igRenderPlatformWindowsDefault") RenderPlatformWindowsDefault :: proc() ---
	@(link_name="igRenderPlatformWindowsDefaultEx") RenderPlatformWindowsDefaultEx :: proc(platform_render_arg: rawptr, renderer_render_arg: rawptr) ---
	@(link_name="igDestroyPlatformWindows") DestroyPlatformWindows :: proc() ---
	@(link_name="igFindViewportByID") FindViewportByID :: proc(viewport_id: ImGuiID) -> ^ImGuiViewport ---
	@(link_name="igFindViewportByPlatformHandle") FindViewportByPlatformHandle :: proc(platform_handle: rawptr) -> ^ImGuiViewport ---
	ImVector_Construct :: proc(vector: rawptr) ---
	ImVector_Destruct :: proc(vector: rawptr) ---
	ImGuiPlatformIO_SetPlatform_GetWindowWorkAreaInsets :: proc(getWindowWorkAreaInsetsFunc: proc "c" (_0: ^ImGuiViewport, _1: ^ImVec4)) ---
	ImGuiPlatformIO_SetPlatform_GetWindowFramebufferScale :: proc(getWindowFramebufferScaleFunc: proc "c" (_0: ^ImGuiViewport, _1: ^ImVec2)) ---
	ImGuiPlatformIO_SetPlatform_GetWindowPos :: proc(getWindowPosFunc: proc "c" (_0: ^ImGuiViewport, _1: ^ImVec2)) ---
	ImGuiPlatformIO_SetPlatform_GetWindowSize :: proc(getWindowSizeFunc: proc "c" (_0: ^ImGuiViewport, _1: ^ImVec2)) ---
	DearBindings_GetVersion :: proc() -> cstring ---
	DearBindings_GetVersionNumber :: proc() -> c.int ---
	ImGuiStyle_ScaleAllSizes :: proc(self: ^ImGuiStyle, scale_factor: c.float) ---
	ImGuiIO_AddKeyEvent :: proc(self: ^ImGuiIO, key: ImGuiKey, down: c.bool) ---
	ImGuiIO_AddKeyAnalogEvent :: proc(self: ^ImGuiIO, key: ImGuiKey, down: c.bool, v: c.float) ---
	ImGuiIO_AddMousePosEvent :: proc(self: ^ImGuiIO, x: c.float, y: c.float) ---
	ImGuiIO_AddMouseButtonEvent :: proc(self: ^ImGuiIO, button: c.int, down: c.bool) ---
	ImGuiIO_AddMouseWheelEvent :: proc(self: ^ImGuiIO, wheel_x: c.float, wheel_y: c.float) ---
	ImGuiIO_AddMouseSourceEvent :: proc(self: ^ImGuiIO, source: ImGuiMouseSource) ---
	ImGuiIO_AddMouseViewportEvent :: proc(self: ^ImGuiIO, id: ImGuiID) ---
	ImGuiIO_AddFocusEvent :: proc(self: ^ImGuiIO, focused: c.bool) ---
	ImGuiIO_AddInputCharacter :: proc(self: ^ImGuiIO, c_: c.uint) ---
	ImGuiIO_AddInputCharacterUTF16 :: proc(self: ^ImGuiIO, c_: ImWchar16) ---
	ImGuiIO_AddInputCharactersUTF8 :: proc(self: ^ImGuiIO, str: cstring) ---
	ImGuiIO_SetKeyEventNativeData :: proc(self: ^ImGuiIO, key: ImGuiKey, native_keycode: c.int, native_scancode: c.int) ---
	ImGuiIO_SetKeyEventNativeDataEx :: proc(self: ^ImGuiIO, key: ImGuiKey, native_keycode: c.int, native_scancode: c.int, native_legacy_index: c.int) ---
	ImGuiIO_SetAppAcceptingEvents :: proc(self: ^ImGuiIO, accepting_events: c.bool) ---
	ImGuiIO_ClearEventsQueue :: proc(self: ^ImGuiIO) ---
	ImGuiIO_ClearInputKeys :: proc(self: ^ImGuiIO) ---
	ImGuiIO_ClearInputMouse :: proc(self: ^ImGuiIO) ---
	ImGuiInputTextCallbackData_DeleteChars :: proc(self: ^ImGuiInputTextCallbackData, pos: c.int, bytes_count: c.int) ---
	ImGuiInputTextCallbackData_InsertChars :: proc(self: ^ImGuiInputTextCallbackData, pos: c.int, text: cstring, text_end: cstring) ---
	ImGuiInputTextCallbackData_SelectAll :: proc(self: ^ImGuiInputTextCallbackData) ---
	ImGuiInputTextCallbackData_SetSelection :: proc(self: ^ImGuiInputTextCallbackData, s: c.int, e: c.int) ---
	ImGuiInputTextCallbackData_ClearSelection :: proc(self: ^ImGuiInputTextCallbackData) ---
	ImGuiInputTextCallbackData_HasSelection :: proc(self: ^ImGuiInputTextCallbackData) -> c.bool ---
	ImGuiPayload_Clear :: proc(self: ^ImGuiPayload) ---
	ImGuiPayload_IsDataType :: proc(self: ^ImGuiPayload, type: cstring) -> c.bool ---
	ImGuiPayload_IsPreview :: proc(self: ^ImGuiPayload) -> c.bool ---
	ImGuiPayload_IsDelivery :: proc(self: ^ImGuiPayload) -> c.bool ---
	ImGuiTextFilter_PassFilter :: proc(self: ^ImGuiTextFilter, text: cstring, text_end: cstring) -> c.bool ---
	ImGuiTextFilter_Build :: proc(self: ^ImGuiTextFilter) ---
	ImGuiTextFilter_Clear :: proc(self: ^ImGuiTextFilter) ---
	ImGuiTextFilter_IsActive :: proc(self: ^ImGuiTextFilter) -> c.bool ---
	ImGuiTextFilter_Draw :: proc(self: ^ImGuiTextFilter, label: cstring) -> c.bool ---
	ImGuiTextFilter_DrawWithHint :: proc(self: ^ImGuiTextFilter) -> c.bool ---
	ImGuiTextFilter_DrawWithHintEx :: proc(self: ^ImGuiTextFilter, label: cstring, hint: cstring) -> c.bool ---
	ImGuiTextFilter_DrawFloat :: proc(self: ^ImGuiTextFilter, label: cstring, width: c.float) -> c.bool ---
	ImGuiTextBuffer_begin :: proc(self: ^ImGuiTextBuffer) -> cstring ---
	ImGuiTextBuffer_end :: proc(self: ^ImGuiTextBuffer) -> cstring ---
	ImGuiTextBuffer_size :: proc(self: ^ImGuiTextBuffer) -> c.int ---
	ImGuiTextBuffer_empty :: proc(self: ^ImGuiTextBuffer) -> c.bool ---
	ImGuiTextBuffer_clear :: proc(self: ^ImGuiTextBuffer) ---
	ImGuiTextBuffer_resize :: proc(self: ^ImGuiTextBuffer, size: c.int) ---
	ImGuiTextBuffer_reserve :: proc(self: ^ImGuiTextBuffer, capacity: c.int) ---
	ImGuiTextBuffer_c_str :: proc(self: ^ImGuiTextBuffer) -> cstring ---
	ImGuiTextBuffer_append :: proc(self: ^ImGuiTextBuffer, str: cstring, str_end: cstring) ---
	ImGuiTextBuffer_appendf :: proc(self: ^ImGuiTextBuffer, fmt: cstring, #c_vararg _args: ..any) ---
	ImGuiTextBuffer_appendfv :: proc(self: ^ImGuiTextBuffer, fmt: cstring, args: c.va_list) ---
	ImGuiStorage_Clear :: proc(self: ^ImGuiStorage) ---
	ImGuiStorage_GetInt :: proc(self: ^ImGuiStorage, key: ImGuiID, default_val: c.int) -> c.int ---
	ImGuiStorage_SetInt :: proc(self: ^ImGuiStorage, key: ImGuiID, val: c.int) ---
	ImGuiStorage_GetBool :: proc(self: ^ImGuiStorage, key: ImGuiID, default_val: c.bool) -> c.bool ---
	ImGuiStorage_SetBool :: proc(self: ^ImGuiStorage, key: ImGuiID, val: c.bool) ---
	ImGuiStorage_GetFloat :: proc(self: ^ImGuiStorage, key: ImGuiID, default_val: c.float) -> c.float ---
	ImGuiStorage_SetFloat :: proc(self: ^ImGuiStorage, key: ImGuiID, val: c.float) ---
	ImGuiStorage_GetVoidPtr :: proc(self: ^ImGuiStorage, key: ImGuiID) -> rawptr ---
	ImGuiStorage_SetVoidPtr :: proc(self: ^ImGuiStorage, key: ImGuiID, val: rawptr) ---
	ImGuiStorage_GetIntRef :: proc(self: ^ImGuiStorage, key: ImGuiID, default_val: c.int) -> ^c.int ---
	ImGuiStorage_GetBoolRef :: proc(self: ^ImGuiStorage, key: ImGuiID, default_val: c.bool) -> ^c.bool ---
	ImGuiStorage_GetFloatRef :: proc(self: ^ImGuiStorage, key: ImGuiID, default_val: c.float) -> ^c.float ---
	ImGuiStorage_GetVoidPtrRef :: proc(self: ^ImGuiStorage, key: ImGuiID, default_val: rawptr) -> ^rawptr ---
	ImGuiStorage_BuildSortByKey :: proc(self: ^ImGuiStorage) ---
	ImGuiStorage_SetAllInt :: proc(self: ^ImGuiStorage, val: c.int) ---
	ImGuiListClipper_Begin :: proc(self: ^ImGuiListClipper, items_count: c.int, items_height: c.float) ---
	ImGuiListClipper_End :: proc(self: ^ImGuiListClipper) ---
	ImGuiListClipper_Step :: proc(self: ^ImGuiListClipper) -> c.bool ---
	ImGuiListClipper_IncludeItemByIndex :: proc(self: ^ImGuiListClipper, item_index: c.int) ---
	ImGuiListClipper_IncludeItemsByIndex :: proc(self: ^ImGuiListClipper, item_begin: c.int, item_end: c.int) ---
	ImGuiListClipper_SeekCursorForItem :: proc(self: ^ImGuiListClipper, item_index: c.int) ---
	ImColor_SetHSV :: proc(self: ^ImColor, h: c.float, s: c.float, v: c.float, a: c.float) ---
	ImColor_HSV :: proc(h: c.float, s: c.float, v: c.float, a: c.float) -> ImColor ---
	ImGuiSelectionBasicStorage_ApplyRequests :: proc(self: ^ImGuiSelectionBasicStorage, ms_io: ^ImGuiMultiSelectIO) ---
	ImGuiSelectionBasicStorage_Contains :: proc(self: ^ImGuiSelectionBasicStorage, id: ImGuiID) -> c.bool ---
	ImGuiSelectionBasicStorage_Clear :: proc(self: ^ImGuiSelectionBasicStorage) ---
	ImGuiSelectionBasicStorage_Swap :: proc(self: ^ImGuiSelectionBasicStorage, r: ^ImGuiSelectionBasicStorage) ---
	ImGuiSelectionBasicStorage_SetItemSelected :: proc(self: ^ImGuiSelectionBasicStorage, id: ImGuiID, selected: c.bool) ---
	ImGuiSelectionBasicStorage_GetNextSelectedItem :: proc(self: ^ImGuiSelectionBasicStorage, opaque_it: ^rawptr, out_id: ^ImGuiID) -> c.bool ---
	ImGuiSelectionBasicStorage_GetStorageIdFromIndex :: proc(self: ^ImGuiSelectionBasicStorage, idx: c.int) -> ImGuiID ---
	ImGuiSelectionExternalStorage_ApplyRequests :: proc(self: ^ImGuiSelectionExternalStorage, ms_io: ^ImGuiMultiSelectIO) ---
	ImDrawCmd_GetTexID :: proc(self: ^ImDrawCmd) -> ImTextureID ---
	ImDrawListSplitter_Clear :: proc(self: ^ImDrawListSplitter) ---
	ImDrawListSplitter_ClearFreeMemory :: proc(self: ^ImDrawListSplitter) ---
	ImDrawListSplitter_Split :: proc(self: ^ImDrawListSplitter, draw_list: ^ImDrawList, count: c.int) ---
	ImDrawListSplitter_Merge :: proc(self: ^ImDrawListSplitter, draw_list: ^ImDrawList) ---
	ImDrawListSplitter_SetCurrentChannel :: proc(self: ^ImDrawListSplitter, draw_list: ^ImDrawList, channel_idx: c.int) ---
	ImDrawList_PushClipRect :: proc(self: ^ImDrawList, clip_rect_min: ImVec2, clip_rect_max: ImVec2, intersect_with_current_clip_rect: c.bool) ---
	ImDrawList_PushClipRectFullScreen :: proc(self: ^ImDrawList) ---
	ImDrawList_PopClipRect :: proc(self: ^ImDrawList) ---
	ImDrawList_PushTexture :: proc(self: ^ImDrawList, tex_ref: ImTextureRef) ---
	ImDrawList_PopTexture :: proc(self: ^ImDrawList) ---
	ImDrawList_PushDrawFlag :: proc(self: ^ImDrawList, flags: ImDrawFlags, enabled: c.bool) ---
	ImDrawList_PopDrawFlag :: proc(self: ^ImDrawList) ---
	ImDrawList_GetClipRectMin :: proc(self: ^ImDrawList) -> ImVec2 ---
	ImDrawList_GetClipRectMax :: proc(self: ^ImDrawList) -> ImVec2 ---
	ImDrawList_AddLine :: proc(self: ^ImDrawList, p1: ImVec2, p2: ImVec2, col: ImU32) ---
	ImDrawList_AddLineEx :: proc(self: ^ImDrawList, p1: ImVec2, p2: ImVec2, col: ImU32, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList_AddLineH :: proc(self: ^ImDrawList, min_x: c.float, max_x: c.float, y: c.float, col: ImU32) ---
	ImDrawList_AddLineHEx :: proc(self: ^ImDrawList, min_x: c.float, max_x: c.float, y: c.float, col: ImU32, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList_AddLineV :: proc(self: ^ImDrawList, x: c.float, min_y: c.float, max_y: c.float, col: ImU32) ---
	ImDrawList_AddLineVEx :: proc(self: ^ImDrawList, x: c.float, min_y: c.float, max_y: c.float, col: ImU32, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList_AddRect :: proc(self: ^ImDrawList, p_min: ImVec2, p_max: ImVec2, col: ImU32) ---
	ImDrawList_AddRectEx :: proc(self: ^ImDrawList, p_min: ImVec2, p_max: ImVec2, col: ImU32, rounding: c.float, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList_AddRectFilled :: proc(self: ^ImDrawList, p_min: ImVec2, p_max: ImVec2, col: ImU32) ---
	ImDrawList_AddRectFilledEx :: proc(self: ^ImDrawList, p_min: ImVec2, p_max: ImVec2, col: ImU32, rounding: c.float, flags: ImDrawFlags) ---
	ImDrawList_AddRectFilledMultiColor :: proc(self: ^ImDrawList, p_min: ImVec2, p_max: ImVec2, col_upr_left: ImU32, col_upr_right: ImU32, col_bot_right: ImU32, col_bot_left: ImU32) ---
	ImDrawList_AddQuad :: proc(self: ^ImDrawList, p1: ImVec2, p2: ImVec2, p3: ImVec2, p4: ImVec2, col: ImU32) ---
	ImDrawList_AddQuadEx :: proc(self: ^ImDrawList, p1: ImVec2, p2: ImVec2, p3: ImVec2, p4: ImVec2, col: ImU32, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList_AddQuadFilled :: proc(self: ^ImDrawList, p1: ImVec2, p2: ImVec2, p3: ImVec2, p4: ImVec2, col: ImU32) ---
	ImDrawList_AddTriangle :: proc(self: ^ImDrawList, p1: ImVec2, p2: ImVec2, p3: ImVec2, col: ImU32) ---
	ImDrawList_AddTriangleEx :: proc(self: ^ImDrawList, p1: ImVec2, p2: ImVec2, p3: ImVec2, col: ImU32, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList_AddTriangleFilled :: proc(self: ^ImDrawList, p1: ImVec2, p2: ImVec2, p3: ImVec2, col: ImU32) ---
	ImDrawList_AddCircle :: proc(self: ^ImDrawList, center: ImVec2, radius: c.float, col: ImU32) ---
	ImDrawList_AddCircleEx :: proc(self: ^ImDrawList, center: ImVec2, radius: c.float, col: ImU32, num_segments: c.int, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList_AddCircleFilled :: proc(self: ^ImDrawList, center: ImVec2, radius: c.float, col: ImU32, num_segments: c.int) ---
	ImDrawList_AddNgon :: proc(self: ^ImDrawList, center: ImVec2, radius: c.float, col: ImU32, num_segments: c.int) ---
	ImDrawList_AddNgonEx :: proc(self: ^ImDrawList, center: ImVec2, radius: c.float, col: ImU32, num_segments: c.int, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList_AddNgonFilled :: proc(self: ^ImDrawList, center: ImVec2, radius: c.float, col: ImU32, num_segments: c.int) ---
	ImDrawList_AddEllipse :: proc(self: ^ImDrawList, center: ImVec2, radius: ImVec2, col: ImU32) ---
	ImDrawList_AddEllipseEx :: proc(self: ^ImDrawList, center: ImVec2, radius: ImVec2, col: ImU32, rot: c.float, num_segments: c.int, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList_AddEllipseFilled :: proc(self: ^ImDrawList, center: ImVec2, radius: ImVec2, col: ImU32) ---
	ImDrawList_AddEllipseFilledEx :: proc(self: ^ImDrawList, center: ImVec2, radius: ImVec2, col: ImU32, rot: c.float, num_segments: c.int) ---
	ImDrawList_AddText :: proc(self: ^ImDrawList, pos: ImVec2, col: ImU32, text_begin: cstring) ---
	ImDrawList_AddTextEx :: proc(self: ^ImDrawList, pos: ImVec2, col: ImU32, text_begin: cstring, text_end: cstring) ---
	ImDrawList_AddTextImFontPtr :: proc(self: ^ImDrawList, font: ^ImFont, font_size: c.float, pos: ImVec2, col: ImU32, text_begin: cstring) ---
	ImDrawList_AddTextImFontPtrEx :: proc(self: ^ImDrawList, font: ^ImFont, font_size: c.float, pos: ImVec2, col: ImU32, text_begin: cstring, text_end: cstring, wrap_width: c.float, cpu_fine_clip_rect: ^ImVec4) ---
	ImDrawList_AddBezierCubic :: proc(self: ^ImDrawList, p1: ImVec2, p2: ImVec2, p3: ImVec2, p4: ImVec2, col: ImU32, thickness: c.float, num_segments: c.int, flags: ImDrawFlags) ---
	ImDrawList_AddBezierQuadratic :: proc(self: ^ImDrawList, p1: ImVec2, p2: ImVec2, p3: ImVec2, col: ImU32, thickness: c.float, num_segments: c.int, flags: ImDrawFlags) ---
	ImDrawList_AddPolyline :: proc(self: ^ImDrawList, points: ^ImVec2, num_points: c.int, col: ImU32, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList_AddConvexPolyFilled :: proc(self: ^ImDrawList, points: ^ImVec2, num_points: c.int, col: ImU32, flags: ImDrawFlags) ---
	ImDrawList_AddConcavePolyFilled :: proc(self: ^ImDrawList, points: ^ImVec2, num_points: c.int, col: ImU32) ---
	ImDrawList_AddImage :: proc(self: ^ImDrawList, tex_ref: ImTextureRef, p_min: ImVec2, p_max: ImVec2) ---
	ImDrawList_AddImageEx :: proc(self: ^ImDrawList, tex_ref: ImTextureRef, p_min: ImVec2, p_max: ImVec2, uv_min: ImVec2, uv_max: ImVec2, col: ImU32) ---
	ImDrawList_AddImageQuad :: proc(self: ^ImDrawList, tex_ref: ImTextureRef, p1: ImVec2, p2: ImVec2, p3: ImVec2, p4: ImVec2) ---
	ImDrawList_AddImageQuadEx :: proc(self: ^ImDrawList, tex_ref: ImTextureRef, p1: ImVec2, p2: ImVec2, p3: ImVec2, p4: ImVec2, uv1: ImVec2, uv2: ImVec2, uv3: ImVec2, uv4: ImVec2, col: ImU32) ---
	ImDrawList_AddImageRounded :: proc(self: ^ImDrawList, tex_ref: ImTextureRef, p_min: ImVec2, p_max: ImVec2, uv_min: ImVec2, uv_max: ImVec2, col: ImU32, rounding: c.float, flags: ImDrawFlags) ---
	ImDrawList_PathClear :: proc(self: ^ImDrawList) ---
	ImDrawList_PathLineTo :: proc(self: ^ImDrawList, pos: ImVec2) ---
	ImDrawList_PathLineToMergeDuplicate :: proc(self: ^ImDrawList, pos: ImVec2) ---
	ImDrawList_PathFillConvex :: proc(self: ^ImDrawList, col: ImU32, flags: ImDrawFlags) ---
	ImDrawList_PathFillConcave :: proc(self: ^ImDrawList, col: ImU32) ---
	ImDrawList_PathStroke :: proc(self: ^ImDrawList, col: ImU32, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList_PathArcTo :: proc(self: ^ImDrawList, center: ImVec2, radius: c.float, a_min: c.float, a_max: c.float, num_segments: c.int) ---
	ImDrawList_PathArcToFast :: proc(self: ^ImDrawList, center: ImVec2, radius: c.float, a_min_of_12: c.int, a_max_of_12: c.int) ---
	ImDrawList_PathEllipticalArcTo :: proc(self: ^ImDrawList, center: ImVec2, radius: ImVec2, rot: c.float, a_min: c.float, a_max: c.float) ---
	ImDrawList_PathEllipticalArcToEx :: proc(self: ^ImDrawList, center: ImVec2, radius: ImVec2, rot: c.float, a_min: c.float, a_max: c.float, num_segments: c.int) ---
	ImDrawList_PathBezierCubicCurveTo :: proc(self: ^ImDrawList, p2: ImVec2, p3: ImVec2, p4: ImVec2, num_segments: c.int) ---
	ImDrawList_PathBezierQuadraticCurveTo :: proc(self: ^ImDrawList, p2: ImVec2, p3: ImVec2, num_segments: c.int) ---
	ImDrawList_PathRect :: proc(self: ^ImDrawList, rect_min: ImVec2, rect_max: ImVec2, rounding: c.float, flags: ImDrawFlags) ---
	ImDrawList_AddCallback :: proc(self: ^ImDrawList, callback: ImDrawCallback) ---
	ImDrawList_AddCallbackEx :: proc(self: ^ImDrawList, callback: ImDrawCallback, userdata: rawptr, userdata_size: c.size_t) ---
	ImDrawList_AddDrawCmd :: proc(self: ^ImDrawList) ---
	ImDrawList_CloneOutput :: proc(self: ^ImDrawList) -> ^ImDrawList ---
	ImDrawList_ChannelsSplit :: proc(self: ^ImDrawList, count: c.int) ---
	ImDrawList_ChannelsMerge :: proc(self: ^ImDrawList) ---
	ImDrawList_ChannelsSetCurrent :: proc(self: ^ImDrawList, n: c.int) ---
	ImDrawList_PrimReserve :: proc(self: ^ImDrawList, idx_count: c.int, vtx_count: c.int) ---
	ImDrawList_PrimUnreserve :: proc(self: ^ImDrawList, idx_count: c.int, vtx_count: c.int) ---
	ImDrawList_PrimRect :: proc(self: ^ImDrawList, a: ImVec2, b: ImVec2, col: ImU32) ---
	ImDrawList_PrimRectUV :: proc(self: ^ImDrawList, a: ImVec2, b: ImVec2, uv_a: ImVec2, uv_b: ImVec2, col: ImU32) ---
	ImDrawList_PrimQuadUV :: proc(self: ^ImDrawList, a: ImVec2, b: ImVec2, c_: ImVec2, d: ImVec2, uv_a: ImVec2, uv_b: ImVec2, uv_c: ImVec2, uv_d: ImVec2, col: ImU32) ---
	ImDrawList_PrimWriteVtx :: proc(self: ^ImDrawList, pos: ImVec2, uv: ImVec2, col: ImU32) ---
	ImDrawList_PrimWriteIdx :: proc(self: ^ImDrawList, idx: ImDrawIdx) ---
	ImDrawList_PrimVtx :: proc(self: ^ImDrawList, pos: ImVec2, uv: ImVec2, col: ImU32) ---
	ImDrawList_AddRectImDrawFlags :: proc(self: ^ImDrawList, p_min: ImVec2, p_max: ImVec2, col: ImU32, rounding: c.float, flags: ImDrawFlags, thickness: c.float) ---
	ImDrawList_AddPolylineImDrawFlags :: proc(self: ^ImDrawList, points: ^ImVec2, num_points: c.int, col: ImU32, flags: ImDrawFlags, thickness: c.float) ---
	ImDrawList_PathStrokeImDrawFlags :: proc(self: ^ImDrawList, col: ImU32, flags: ImDrawFlags, thickness: c.float) ---
	ImDrawList_PushTextureID :: proc(self: ^ImDrawList, tex_ref: ImTextureRef) ---
	ImDrawList_PopTextureID :: proc(self: ^ImDrawList) ---
	ImDrawList__SetDrawListSharedData :: proc(self: ^ImDrawList, data: ^ImDrawListSharedData) ---
	ImDrawList__ResetForNewFrame :: proc(self: ^ImDrawList) ---
	ImDrawList__SetPixelDensity :: proc(self: ^ImDrawList, pixel_density: c.float) ---
	ImDrawList__ClearFreeMemory :: proc(self: ^ImDrawList) ---
	ImDrawList__PopUnusedDrawCmd :: proc(self: ^ImDrawList) ---
	ImDrawList__TryMergeDrawCmds :: proc(self: ^ImDrawList) ---
	ImDrawList__OnChangedClipRect :: proc(self: ^ImDrawList) ---
	ImDrawList__OnChangedTexture :: proc(self: ^ImDrawList) ---
	ImDrawList__OnChangedVtxOffset :: proc(self: ^ImDrawList) ---
	ImDrawList__SetTexture :: proc(self: ^ImDrawList, tex_ref: ImTextureRef) ---
	ImDrawList__CalcCircleAutoSegmentCount :: proc(self: ^ImDrawList, radius: c.float) -> c.int ---
	ImDrawList__PathArcToFastEx :: proc(self: ^ImDrawList, center: ImVec2, radius: c.float, a_min_sample: c.int, a_max_sample: c.int, a_step: c.int) ---
	ImDrawList__PathArcToN :: proc(self: ^ImDrawList, center: ImVec2, radius: c.float, a_min: c.float, a_max: c.float, num_segments: c.int) ---
	ImDrawList__AddRectFilledBaked :: proc(self: ^ImDrawList, p_min: ImVec2, p_max: ImVec2, col: ImU32, r: c.float, tex_uvs: ImVec4, flags: ImDrawFlags) ---
	ImDrawList__AddRectBaked :: proc(self: ^ImDrawList, p_min: ImVec2, p_max: ImVec2, col: ImU32, r: c.float, t: c.float, tex_uvs: ImVec4, flags: ImDrawFlags) ---
	ImDrawList__AddLine :: proc(self: ^ImDrawList, p1: ImVec2, p2: ImVec2, col: ImU32, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList__AddRectTinyRounding :: proc(self: ^ImDrawList, p_min: ImVec2, p_max: ImVec2, col: ImU32, rounding: c.float, thickness: c.float, flags: ImDrawFlags) ---
	ImDrawList__SelectLineTexture :: proc(self: ^ImDrawList, screen_thickness: c.float, out_uv0: ^ImVec2, out_uv1: ^ImVec2, out_fringe: ^c.float, flags: ImDrawFlags) ---
	ImDrawList__CalculateCenterBiasedOffset :: proc(self: ^ImDrawList, thickness: c.float) -> c.float ---
	ImDrawList__AddPolyline :: proc(self: ^ImDrawList, points: ^ImVec2, num_points: c.int, col: ImU32, thickness: c.float, flags: ImDrawFlags, max_inner_offset: c.float) ---
	ImDrawData_Clear :: proc(self: ^ImDrawData) ---
	ImDrawData_AddDrawList :: proc(self: ^ImDrawData, draw_list: ^ImDrawList) ---
	ImDrawData_DeIndexAllBuffers :: proc(self: ^ImDrawData) ---
	ImDrawData_ScaleClipRects :: proc(self: ^ImDrawData, fb_scale: ImVec2) ---
	ImTextureData_Create :: proc(self: ^ImTextureData, format: ImTextureFormat, w: c.int, h: c.int) ---
	ImTextureData_DestroyPixels :: proc(self: ^ImTextureData) ---
	ImTextureData_GetPixels :: proc(self: ^ImTextureData) -> rawptr ---
	ImTextureData_GetPixelsAt :: proc(self: ^ImTextureData, x: c.int, y: c.int) -> rawptr ---
	ImTextureData_GetSizeInBytes :: proc(self: ^ImTextureData) -> c.int ---
	ImTextureData_GetPitch :: proc(self: ^ImTextureData) -> c.int ---
	ImTextureData_GetTexRef :: proc(self: ^ImTextureData) -> ImTextureRef ---
	ImTextureData_GetTexID :: proc(self: ^ImTextureData) -> ImTextureID ---
	ImTextureData_SetTexID :: proc(self: ^ImTextureData, tex_id: ImTextureID) ---
	ImTextureData_SetStatus :: proc(self: ^ImTextureData, status: ImTextureStatus) ---
	ImFontGlyphRangesBuilder_Clear :: proc(self: ^ImFontGlyphRangesBuilder) ---
	ImFontGlyphRangesBuilder_GetBit :: proc(self: ^ImFontGlyphRangesBuilder, n: c.size_t) -> c.bool ---
	ImFontGlyphRangesBuilder_SetBit :: proc(self: ^ImFontGlyphRangesBuilder, n: c.size_t) ---
	ImFontGlyphRangesBuilder_AddChar :: proc(self: ^ImFontGlyphRangesBuilder, c_: ImWchar) ---
	ImFontGlyphRangesBuilder_AddText :: proc(self: ^ImFontGlyphRangesBuilder, text: cstring, text_end: cstring) ---
	ImFontGlyphRangesBuilder_AddRanges :: proc(self: ^ImFontGlyphRangesBuilder, ranges: ^ImWchar) ---
	ImFontGlyphRangesBuilder_BuildRanges :: proc(self: ^ImFontGlyphRangesBuilder, out_ranges: ^ImVector_ImWchar) ---
	ImFontAtlas_AddFont :: proc(self: ^ImFontAtlas, font_cfg: ^ImFontConfig) -> ^ImFont ---
	ImFontAtlas_AddFontDefault :: proc(self: ^ImFontAtlas, font_cfg: ^ImFontConfig) -> ^ImFont ---
	ImFontAtlas_AddFontDefaultVector :: proc(self: ^ImFontAtlas, font_cfg: ^ImFontConfig) -> ^ImFont ---
	ImFontAtlas_AddFontDefaultBitmap :: proc(self: ^ImFontAtlas, font_cfg: ^ImFontConfig) -> ^ImFont ---
	ImFontAtlas_AddFontFromFileTTF :: proc(self: ^ImFontAtlas, filename: cstring, size_pixels: c.float, font_cfg: ^ImFontConfig, glyph_ranges: ^ImWchar) -> ^ImFont ---
	ImFontAtlas_AddFontFromMemoryTTF :: proc(self: ^ImFontAtlas, font_data: rawptr, font_data_size: c.int, size_pixels: c.float, font_cfg: ^ImFontConfig, glyph_ranges: ^ImWchar) -> ^ImFont ---
	ImFontAtlas_AddFontFromMemoryCompressedTTF :: proc(self: ^ImFontAtlas, compressed_font_data: rawptr, compressed_font_data_size: c.int, size_pixels: c.float, font_cfg: ^ImFontConfig, glyph_ranges: ^ImWchar) -> ^ImFont ---
	ImFontAtlas_AddFontFromMemoryCompressedBase85TTF :: proc(self: ^ImFontAtlas, compressed_font_data_base85: cstring, size_pixels: c.float, font_cfg: ^ImFontConfig, glyph_ranges: ^ImWchar) -> ^ImFont ---
	ImFontAtlas_RemoveFont :: proc(self: ^ImFontAtlas, font: ^ImFont) ---
	ImFontAtlas_CompactCache :: proc(self: ^ImFontAtlas) ---
	ImFontAtlas_SetFontLoader :: proc(self: ^ImFontAtlas, font_loader: ^ImFontLoader) ---
	ImFontAtlas_Clear :: proc(self: ^ImFontAtlas) ---
	ImFontAtlas_ClearFonts :: proc(self: ^ImFontAtlas) ---
	ImFontAtlas_ClearInputData :: proc(self: ^ImFontAtlas) ---
	ImFontAtlas_ClearTexData :: proc(self: ^ImFontAtlas) ---
	ImFontAtlas_Build :: proc(self: ^ImFontAtlas) -> c.bool ---
	ImFontAtlas_GetTexDataAsAlpha8 :: proc(self: ^ImFontAtlas, out_pixels: ^^c.uchar, out_width: ^c.int, out_height: ^c.int, out_bytes_per_pixel: ^c.int) ---
	ImFontAtlas_GetTexDataAsRGBA32 :: proc(self: ^ImFontAtlas, out_pixels: ^^c.uchar, out_width: ^c.int, out_height: ^c.int, out_bytes_per_pixel: ^c.int) ---
	ImFontAtlas_SetTexID :: proc(self: ^ImFontAtlas, id: ImTextureID) ---
	ImFontAtlas_SetTexIDImTextureRef :: proc(self: ^ImFontAtlas, id: ImTextureRef) ---
	ImFontAtlas_IsBuilt :: proc(self: ^ImFontAtlas) -> c.bool ---
	ImFontAtlas_GetGlyphRangesDefault :: proc(self: ^ImFontAtlas) -> ^ImWchar ---
	ImFontAtlas_GetGlyphRangesGreek :: proc(self: ^ImFontAtlas) -> ^ImWchar ---
	ImFontAtlas_GetGlyphRangesKorean :: proc(self: ^ImFontAtlas) -> ^ImWchar ---
	ImFontAtlas_GetGlyphRangesJapanese :: proc(self: ^ImFontAtlas) -> ^ImWchar ---
	ImFontAtlas_GetGlyphRangesChineseFull :: proc(self: ^ImFontAtlas) -> ^ImWchar ---
	ImFontAtlas_GetGlyphRangesChineseSimplifiedCommon :: proc(self: ^ImFontAtlas) -> ^ImWchar ---
	ImFontAtlas_GetGlyphRangesCyrillic :: proc(self: ^ImFontAtlas) -> ^ImWchar ---
	ImFontAtlas_GetGlyphRangesThai :: proc(self: ^ImFontAtlas) -> ^ImWchar ---
	ImFontAtlas_GetGlyphRangesVietnamese :: proc(self: ^ImFontAtlas) -> ^ImWchar ---
	ImFontAtlas_AddCustomRect :: proc(self: ^ImFontAtlas, width: c.int, height: c.int, out_r: ^ImFontAtlasRect) -> ImFontAtlasRectId ---
	ImFontAtlas_RemoveCustomRect :: proc(self: ^ImFontAtlas, id: ImFontAtlasRectId) ---
	ImFontAtlas_GetCustomRect :: proc(self: ^ImFontAtlas, id: ImFontAtlasRectId, out_r: ^ImFontAtlasRect) -> c.bool ---
	ImFontAtlas_AddCustomRectRegular :: proc(self: ^ImFontAtlas, w: c.int, h: c.int) -> ImFontAtlasRectId ---
	ImFontAtlas_GetCustomRectByIndex :: proc(self: ^ImFontAtlas, id: ImFontAtlasRectId) -> ^ImFontAtlasRect ---
	ImFontAtlas_CalcCustomRectUV :: proc(self: ^ImFontAtlas, r: ^ImFontAtlasRect, out_uv_min: ^ImVec2, out_uv_max: ^ImVec2) ---
	ImFontAtlas_AddCustomRectFontGlyph :: proc(self: ^ImFontAtlas, font: ^ImFont, codepoint: ImWchar, w: c.int, h: c.int, advance_x: c.float, offset: ImVec2) -> ImFontAtlasRectId ---
	ImFontAtlas_AddCustomRectFontGlyphForSize :: proc(self: ^ImFontAtlas, font: ^ImFont, font_size: c.float, codepoint: ImWchar, w: c.int, h: c.int, advance_x: c.float, offset: ImVec2) -> ImFontAtlasRectId ---
	ImFontBaked_ClearOutputData :: proc(self: ^ImFontBaked) ---
	ImFontBaked_FindGlyph :: proc(self: ^ImFontBaked, c_: ImWchar) -> ^ImFontGlyph ---
	ImFontBaked_FindGlyphNoFallback :: proc(self: ^ImFontBaked, c_: ImWchar) -> ^ImFontGlyph ---
	ImFontBaked_GetCharAdvance :: proc(self: ^ImFontBaked, c_: ImWchar) -> c.float ---
	ImFontBaked_IsGlyphLoaded :: proc(self: ^ImFontBaked, c_: ImWchar) -> c.bool ---
	ImFont_IsGlyphInFont :: proc(self: ^ImFont, c_: ImWchar) -> c.bool ---
	ImFont_IsLoaded :: proc(self: ^ImFont) -> c.bool ---
	ImFont_GetDebugName :: proc(self: ^ImFont) -> cstring ---
	ImFont_GetFontBaked :: proc(self: ^ImFont, font_size: c.float) -> ^ImFontBaked ---
	ImFont_GetFontBakedEx :: proc(self: ^ImFont, font_size: c.float, density: c.float) -> ^ImFontBaked ---
	ImFont_CalcTextSizeA :: proc(self: ^ImFont, size: c.float, max_width: c.float, wrap_width: c.float, text_begin: cstring) -> ImVec2 ---
	ImFont_CalcTextSizeAEx :: proc(self: ^ImFont, size: c.float, max_width: c.float, wrap_width: c.float, text_begin: cstring, text_end: cstring, out_remaining: ^cstring) -> ImVec2 ---
	ImFont_CalcWordWrapPosition :: proc(self: ^ImFont, size: c.float, text: cstring, text_end: cstring, wrap_width: c.float) -> cstring ---
	ImFont_RenderChar :: proc(self: ^ImFont, draw_list: ^ImDrawList, size: c.float, pos: ImVec2, col: ImU32, c_: ImWchar) ---
	ImFont_RenderCharEx :: proc(self: ^ImFont, draw_list: ^ImDrawList, size: c.float, pos: ImVec2, col: ImU32, c_: ImWchar, cpu_fine_clip: ^ImVec4) ---
	ImFont_RenderText :: proc(self: ^ImFont, draw_list: ^ImDrawList, size: c.float, pos: ImVec2, col: ImU32, clip_rect: ImVec4, text_begin: cstring, text_end: cstring, wrap_width: c.float, flags: ImDrawTextFlags) ---
	ImFont_CalcWordWrapPositionA :: proc(self: ^ImFont, scale: c.float, text: cstring, text_end: cstring, wrap_width: c.float) -> cstring ---
	ImFont_ClearOutputData :: proc(self: ^ImFont) ---
	ImFont_AddRemapCodepoint :: proc(self: ^ImFont, from_codepoint: ImWchar, to_codepoint: ImWchar) ---
	ImFont_AddRemapCodepointToGlyphIndex :: proc(self: ^ImFont, from_codepoint: ImWchar, font_src_idx: c.int, glyph_idx: c.int) ---
	ImFont_IsGlyphRangeUnused :: proc(self: ^ImFont, c_begin: c.uint, c_last: c.uint) -> c.bool ---
	ImGuiViewport_GetCenter :: proc(self: ^ImGuiViewport) -> ImVec2 ---
	ImGuiViewport_GetWorkCenter :: proc(self: ^ImGuiViewport) -> ImVec2 ---
	ImGuiViewport_GetDebugName :: proc(self: ^ImGuiViewport) -> cstring ---
	ImGuiPlatformIO_ClearPlatformHandlers :: proc(self: ^ImGuiPlatformIO) ---
	ImGuiPlatformIO_ClearRendererHandlers :: proc(self: ^ImGuiPlatformIO) ---
	@(link_name="igSetColorEditOptions") SetColorEditOptions :: proc(flags: ImGuiColorEditFlags) ---
	@(link_name="igPushFont") PushFont :: proc(font: ^ImFont) ---
	@(link_name="igSetWindowFontScale") SetWindowFontScale :: proc(scale: c.float) ---
	@(link_name="igImageImVec4") ImageImVec4 :: proc(tex_ref: ImTextureRef, image_size: ImVec2, uv0: ImVec2, uv1: ImVec2, tint_col: ImVec4, border_col: ImVec4) ---
	@(link_name="igPushButtonRepeat") PushButtonRepeat :: proc(repeat: c.bool) ---
	@(link_name="igPopButtonRepeat") PopButtonRepeat :: proc() ---
	@(link_name="igPushTabStop") PushTabStop :: proc(tab_stop: c.bool) ---
	@(link_name="igPopTabStop") PopTabStop :: proc() ---
	@(link_name="igGetContentRegionMax") GetContentRegionMax :: proc() -> ImVec2 ---
	@(link_name="igGetWindowContentRegionMin") GetWindowContentRegionMin :: proc() -> ImVec2 ---
	@(link_name="igGetWindowContentRegionMax") GetWindowContentRegionMax :: proc() -> ImVec2 ---
}

