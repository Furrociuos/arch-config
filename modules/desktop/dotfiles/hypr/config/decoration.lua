local theme = require("config.theme")

hl.config({
	decoration = {
		rounding = 20,
		rounding_power = 2,

		blur = {
			enabled = true,
			size = 2,
			passes = 3,
		},

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		wobble = {
			enabled = false,
		},
	},
})

hl.layer_rule({
	name = "grimblast",
	match = { namespace = "hyprpicker||selection" },
	animation = "fade",
})

hl.layer_rule({
	match = { namespace = "dms:.*" },
	no_anim = true,
})

hl.layer_rule({
  name = "noctalia-no-anim",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
})

hl.layer_rule({
	match = { namespace = "dms:(color-picker|clipboard|spotlight|settings|power-menu)" },
	blur = true,
	ignore_alpha = 0,
})

hl.layer_rule({
  match = { namespace = "overlay" },
  animation = "slide right"
})

hl.layer_rule({
  match = { namespace = "overlay-notice" },
  animation = "fade"
})

hl.layer_rule({
  match = { namespace = "gamepad-osk" },
  animation = "slide",
  blur = false
})

local ht = require("hyprtoolkit")

local BAR_HEIGHT = 32

local function fill()
    return ht.dynamic_size(ht.HT_SIZE_PERCENT, ht.HT_SIZE_PERCENT, 1, 1)
end

local function button(label, on_click)
    return ht.ButtonBuilder.begin()
        :label(label)
        :no_border(true)
        :no_bg(true)
        :size(ht.dynamic_size(ht.HT_SIZE_ABSOLUTE, ht.HT_SIZE_PERCENT, BAR_HEIGHT, 1))
        :on_main_click(on_click)
        :commence()
end


hl.decoration.register("titlebar", {
    edge = "top",
    size = BAR_HEIGHT,
    layer = "under",
    priority = 10001,

    create = function(deco)
        local window = deco.window

        local background = ht.RectangleBuilder.begin()
            :color(theme.color("surface", 0xEE))
            :rounding({ top_left = 20, top_right = 20, bottom_left = 0, bottom_right = 0 })
            :size(fill())
            :commence()

        local row = ht.RowLayoutBuilder.begin()
            :gap(6)
            :size(fill())
            :commence()

        -- everything left of the buttons: shows the title, drags the window
        
        local function spacer(w)
        return ht.NullBuilder.begin()
          :size(ht.dynamic_size(ht.HT_SIZE_ABSOLUTE, ht.HT_SIZE_PERCENT, w, 1))
          :commence()
        end

        local drag_area = ht.NullBuilder.begin():commence()
        drag_area:set_grow(true)
        drag_area:set_receives_mouse(true)
        drag_area:set_mouse_button(function(mouse_button, pressed)
            if pressed and mouse_button == ht.MOUSE_BUTTON_LEFT then
                deco:drag()
            end
        end)

        local title = ht.TextBuilder.begin()
            :text(window.title)
            :color(theme.color("on_surface"))
            :commence()
        title:set_position_flag(ht.HT_POSITION_FLAG_VCENTER, true)
        drag_area:add_child(title)

        row:add_child(spacer(12))
        row:add_child(drag_area)
        row:add_child(button("✕", function()
            hl.dispatch(hl.dsp.window.close({ window = window }))
        end))
        row:add_child(spacer(12))

        background:add_child(row)
        deco.root:add_child(background)

        -- keep the title up to date
        deco:on("window.title", function(w)
            if w == window then
                title:set_text(w.title)
            end
        end)

        -- focus the window when its bar is clicked
        deco:on("decoration.pointer_button", function(w, name, _, pressed)
            if pressed and w == window and name == deco.name then
                hl.dispatch(hl.dsp.focus({ window = w }))
            end
        end)
    end,
})

hl.window_rule({ match = { csd = false }, decorations = "titlebar" })
