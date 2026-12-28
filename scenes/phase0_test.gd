extends Node3D

## Minimal Phase 0 verification scene script.
## Rotates the test cube and updates the diagnostic overlay (FPS, renderer, device model).

const HUD_UPDATE_INTERVAL_SEC: float = 0.25
const LOG_INTERVAL_SEC: float = 2.0
const CUBE_ROTATION_SPEED_RAD: Vector3 = Vector3(0.45, 0.9, 0.15)

@onready var test_cube: MeshInstance3D = $TestCube
@onready var safe_margin: MarginContainer = $HudLayer/SafeMargin
@onready var info_label: Label = $HudLayer/SafeMargin/InfoPanel/InfoLabel

var _hud_timer: float = HUD_UPDATE_INTERVAL_SEC
var _log_timer: float = LOG_INTERVAL_SEC
var _renderer_name: String = ""
var _adapter_name: String = ""
var _device_model: String = ""
var _os_summary: String = ""


func _ready() -> void:
	_renderer_name = RenderingServer.get_current_rendering_method()
	_adapter_name = RenderingServer.get_video_adapter_name()
	_device_model = OS.get_model_name()
	_os_summary = "%s %s" % [OS.get_name(), OS.get_version()]
	_apply_safe_area()
	_update_info_label()
	print("[Phase0Test] ready renderer=%s adapter=%s device=%s os=%s" % [
		_renderer_name,
		_adapter_name,
		_device_model,
		_os_summary,
	])


func _process(delta: float) -> void:
	test_cube.rotate_x(CUBE_ROTATION_SPEED_RAD.x * delta)
	test_cube.rotate_y(CUBE_ROTATION_SPEED_RAD.y * delta)
	test_cube.rotate_z(CUBE_ROTATION_SPEED_RAD.z * delta)

	_hud_timer += delta
	if _hud_timer >= HUD_UPDATE_INTERVAL_SEC:
		_hud_timer = 0.0
		_update_info_label()

	_log_timer += delta
	if _log_timer >= LOG_INTERVAL_SEC:
		_log_timer = 0.0
		print("[Phase0Test] fps=%d frame_ms=%.2f renderer=%s device=%s" % [
			Engine.get_frames_per_second(),
			delta * 1000.0,
			_renderer_name,
			_device_model,
		])


func _apply_safe_area() -> void:
	if not OS.has_feature("android"):
		return
	var safe_area: Rect2i = DisplayServer.get_display_safe_area()
	var window_size: Vector2i = DisplayServer.window_get_size()
	if window_size.x <= 0 or window_size.y <= 0 or safe_area.size.x <= 0:
		return
	var vp_size: Vector2 = get_viewport().get_visible_rect().size
	var scale_x: float = vp_size.x / float(window_size.x)
	var scale_y: float = vp_size.y / float(window_size.y)
	var left_pad: float = maxf(24.0, float(safe_area.position.x) * scale_x + 16.0)
	var top_pad: float = maxf(24.0, float(safe_area.position.y) * scale_y + 16.0)
	safe_margin.offset_left = left_pad
	safe_margin.offset_top = top_pad


func _update_info_label() -> void:
	var fps: int = Engine.get_frames_per_second()
	var frame_ms: float = 0.0 if fps <= 0 else (1000.0 / float(fps))
	info_label.text = (
		"Arcane Alchemist - Phase 0\n"
		+ "FPS: %d (%.1f ms)\n"
		+ "Renderer: %s (%s)\n"
		+ "Device: %s (%s)"
	) % [
		fps,
		frame_ms,
		_renderer_name,
		_adapter_name,
		_device_model,
		_os_summary,
	]
