extends RefCounted

const TEXT := Color("eef4ff")
const MUTED := Color("acbcd1")
const ACCENT := Color("70e5bd")
const SURFACE := Color("151f30")
const INSET := Color("0f1827")
const BORDER := Color("2a3a52")
const FOCUS := Color("8ebcff")

static func box(fill: Color, stroke: Color, radius: int, horizontal: int, vertical: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = stroke
	style.set_border_width_all(1)
	style.set_corner_radius_all(radius)
	style.content_margin_left = horizontal
	style.content_margin_right = horizontal
	style.content_margin_top = vertical
	style.content_margin_bottom = vertical
	return style

static func make_theme() -> Theme:
	var theme := Theme.new()
	theme.default_font_size = 16
	var strong := SystemFont.new()
	strong.font_names = PackedStringArray(["Segoe UI", "Noto Sans"])
	strong.font_weight = 600
	theme.set_type_variation("Heading", "Label")
	theme.set_font("font", "Heading", strong)
	var focus := box(Color.TRANSPARENT, FOCUS, 8, 0, 0)
	focus.set_border_width_all(2)
	for type in ["Button", "CheckBox", "OptionButton"]:
		for state in ["normal", "hover", "pressed", "hover_pressed"]:
			var fill := Color("1e2c41") if state == "normal" else Color("2a405c")
			theme.set_stylebox(state, type, box(fill, BORDER, 8, 10, 5))
		theme.set_stylebox("disabled", type, box(INSET, BORDER, 8, 10, 5))
		theme.set_stylebox("focus", type, focus)
		theme.set_color("font_color", type, TEXT)
		theme.set_color("font_disabled_color", type, Color("778ba6"))
	theme.set_font_size("font_size", "CheckBox", 14)
	theme.set_constant("h_separation", "CheckBox", 6)
	for state in ["checked", "unchecked", "checked_disabled", "unchecked_disabled"]:
		var tint := "#70e5bd" if state.begins_with("checked") else "#a8bbd2"
		var mark := '<path d="M4 8l3 3 5-6"/>' if state.begins_with("checked") else ""
		theme.set_icon(state, "CheckBox", _icon('<svg xmlns="http://www.w3.org/2000/svg" width="16" height="16"><g fill="none" stroke="%s" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><rect x="1.5" y="1.5" width="13" height="13" rx="3"/>%s</g></svg>' % [tint, mark]))
	theme.set_type_variation("PrimaryButton", "Button")
	theme.set_font("font", "PrimaryButton", strong)
	for state in ["normal", "hover", "pressed", "hover_pressed"]:
		var fill := ACCENT if state == "normal" else Color("a4f2d7")
		theme.set_stylebox(state, "PrimaryButton", box(fill, fill, 8, 12, 8))
	for state in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color", "font_hover_pressed_color"]:
		theme.set_color(state, "PrimaryButton", Color("0c2722"))
	theme.set_type_variation("CompactButton", "Button")
	theme.set_font_size("font_size", "CompactButton", 14)
	var field := box(INSET, BORDER, 8, 10, 4)
	theme.set_stylebox("normal", "LineEdit", field)
	theme.set_stylebox("focus", "LineEdit", focus)
	theme.set_color("font_color", "LineEdit", TEXT)
	theme.set_color("font_placeholder_color", "LineEdit", Color("8498b2"))
	theme.set_stylebox("panel", "PopupMenu", box(SURFACE, BORDER, 8, 5, 5))
	theme.set_stylebox("hover", "PopupMenu", box(Color("253b56"), Color.TRANSPARENT, 5, 0, 0))
	theme.set_color("font_color", "PopupMenu", TEXT)
	var separator := StyleBoxLine.new()
	separator.color = BORDER
	theme.set_stylebox("separator", "HSeparator", separator)
	_style_tree(theme, focus, strong)
	return theme

static func _style_tree(theme: Theme, focus: StyleBox, strong: Font) -> void:
	theme.set_stylebox("panel", "Tree", box(INSET, BORDER, 9, 5, 5))
	theme.set_stylebox("focus", "Tree", focus)
	var header := box(Color("1e2c41"), Color.TRANSPARENT, 4, 6, 4)
	for state in ["title_button_normal", "title_button_hover", "title_button_pressed"]:
		theme.set_stylebox(state, "Tree", header)
	theme.set_font("title_button_font", "Tree", strong)
	theme.set_font_size("title_button_font_size", "Tree", 13)
	theme.set_color("title_button_color", "Tree", MUTED)
	theme.set_color("font_color", "Tree", TEXT)
	theme.set_color("font_selected_color", "Tree", TEXT)
	theme.set_color("guide_color", "Tree", Color("23334a"))
	theme.set_constant("v_separation", "Tree", 5)
	var selected := box(Color("1b3b3c"), Color.TRANSPARENT, 4, 0, 0)
	for state in ["selected", "selected_focus", "hovered_selected", "hovered_selected_focus"]:
		theme.set_stylebox(state, "Tree", selected)
	theme.set_stylebox("hovered", "Tree", box(Color("21334b"), Color.TRANSPARENT, 4, 0, 0))

static func _icon(svg: String) -> ImageTexture:
	var source := Image.new()
	source.load_svg_from_string(svg)
	return ImageTexture.create_from_image(source)
