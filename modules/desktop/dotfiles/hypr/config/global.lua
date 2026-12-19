Terminal = "kitty"
FileManager = "luciole"
Browser = "zen-browser"
Discord = "vesktop"
Screenshots = "$HOME/Pictures/Screenshots"

Font = "JetBrainsMono Nerd Font"

Mod = "SUPER"

function bind(keys, action, opts)
	hl.bind(table.concat(keys, " + "), action, opts)
end

local smw = require("plugins.split-monitor-workspaces")

function focus_or_workspace(dir, ws)
    return function()
        local before = hl.get_active_window()

        if not before then
            hl.dispatch(smw.cycle_workspaces(ws))
            return
        end

        hl.dispatch(hl.dsp.focus({ direction = dir }))

        local after = hl.get_active_window()
        if not after or after.address == before.address then
            hl.dispatch(smw.cycle_workspaces(ws))
        end
    end
end

function layout_bind(bind_table)
    return function ()
        local workspace = hl.get_active_special_workspace() or
                          hl.get_active_workspace()

        if not workspace then
            return
        end

        local layout = workspace.tiled_layout

        if bind_table[layout] then
            hl.dispatch(bind_table[layout])
        end
    end
end

function maximize()
  return function()
    local w = hl.get_active_window()
    if not w then
        return
    end

    local mon = hl.get_active_monitor()
    local ratio = w.size.x / mon.width

    if ratio < 0.97 then
        hl.dispatch(hl.dsp.layout("colresize 1"))
    else
        hl.dispatch(hl.dsp.layout("colresize 0.5"))
    end
  end
end

local toggled = false

function toggle_laptop()
  if toggled then
    hl.dispatch(hl.dsp.reload_config())
  end

    hl.monitor({
      output = "eDP-1",
      disabled = true,
    })

  toggled = true
end
