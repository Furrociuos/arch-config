require("config.global")

hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
    explicit_column_widths = "0.333, 0.5, 0.667",
		focus_fit_method = 1,
		column_width = 0.5,
		wrap_focus = false,
		wrap_swapcol = false,
		follow_min_visible = 1.0,
	},

  gestures = { scrolling = {
    move_snap_cursor = false
  } }
})
