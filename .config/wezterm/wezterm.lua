local wezterm = require 'wezterm'
local mux = wezterm.mux
local act = wezterm.action

local config = wezterm.config_builder()

-- =========================================================
-- WSL2 / ZSH
-- =========================================================

config.default_prog = { 'wsl.exe', '--cd', '~' }

-- =========================================================
-- STARTUP / FULLSCREEN
-- =========================================================

wezterm.on('gui-startup', function(cmd)
    local tab, pane, window = mux.spawn_window(cmd or {})
    window:gui_window():toggle_fullscreen()
end)

-- =========================================================
-- WINDOW
-- =========================================================

config.window_close_confirmation = 'NeverPrompt'
config.window_decorations = 'RESIZE'

config.window_background_opacity = 0.80
config.win32_system_backdrop = 'Acrylic'

config.window_padding = {
    left = 10,
    right = 10,
    top = 5,
    bottom = 5,
}

config.adjust_window_size_when_changing_font_size = false

-- =========================================================
-- FONTS
-- =========================================================

-- Uncomment when installed on Windows.
-- config.font = wezterm.font('MonoLisa Nerd Font Mono')

-- config.font_rules = {
--     {
--         italic = true,
--         intensity = 'Normal',
--         font = wezterm.font('Maple Mono NF', {
--             italic = true,
--         }),
--     },
-- }

config.font_size = 18
config.line_height = 1.0

config.harfbuzz_features = {
    'liga=1',
    'ss02=1',
    'ss03=1',
}

-- =========================================================
-- CATPPUCCIN MOCHA
-- =========================================================

config.color_scheme = 'Catppuccin Mocha'

config.colors = {
    split = '#45475A',

    tab_bar = {
        background = '#1E1E2E',

        active_tab = {
            bg_color = '#1E1E2E',
            fg_color = '#B4BEFE',
        },

        inactive_tab = {
            bg_color = '#1E1E2E',
            fg_color = '#45475A',
        },

        inactive_tab_hover = {
            bg_color = '#1E1E2E',
            fg_color = '#CDD6F4',
        },

        new_tab = {
            bg_color = '#1E1E2E',
            fg_color = '#6C7086',
        },
    },
}

-- =========================================================
-- CURSOR
-- =========================================================

config.default_cursor_style = 'SteadyBlock'
config.hide_mouse_cursor_when_typing = true

-- =========================================================
-- TAB BAR
-- =========================================================

config.enable_tab_bar = true
config.hide_tab_bar_if_only_one_tab = false
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false

config.show_new_tab_button_in_tab_bar = false
config.show_tab_index_in_tab_bar = false

config.tab_max_width = 32

wezterm.on('format-tab-title', function(tab, tabs, panes, cfg, hover, max_width)
    local background = '#1E1E2E'
    local foreground = '#45475A'

    if tab.is_active then
        foreground = '#B4BEFE'
    elseif hover then
        foreground = '#CDD6F4'
    end

    local title = tab.tab_title

    if not title or title == '' then
        title = tab.active_pane.title
    end

    title = wezterm.truncate_right(title or '', 18)

    local index = tostring(tab.tab_index + 1)
    local text = ' ' .. index .. ' 󰓩 ' .. title .. ' '

    if tab.is_active then
        return {
            { Background = { Color = background } },
            { Foreground = { Color = foreground } },
            { Text = '' },

            { Background = { Color = foreground } },
            { Foreground = { Color = '#45475A' } },
            { Text = text },

            { Background = { Color = background } },
            { Foreground = { Color = foreground } },
            { Text = ' ' },
        }
    end

    return {
        { Background = { Color = background } },
        { Foreground = { Color = foreground } },
        { Text = text },
    }
end)

-- =========================================================
-- RIGHT STATUS
-- =========================================================

wezterm.on('update-status', function(window, pane)
    local active_tab = window:active_tab()
    local pane_count = 1

    if active_tab then
        pane_count = #active_tab:panes()
    end

    window:set_right_status(wezterm.format {
        { Foreground = { Color = '#45475A' } },
        { Text = '  ' .. pane_count .. ' ' },
    })
end)

-- =========================================================
-- TERMINAL
-- =========================================================

config.scrollback_lines = 5000
config.use_dead_keys = false

-- =========================================================
-- LEADER
-- =========================================================

config.leader = {
    key = 'Space',
    mods = 'CTRL',
    timeout_milliseconds = 1000,
}

config.disable_default_key_bindings = false

-- =========================================================
-- KEYBINDINGS
-- =========================================================

config.keys = {
    -- Fullscreen
    {
        key = 'Enter',
        mods = 'ALT',
        action = act.ToggleFullScreen,
    },

    -- Kitty-style pane navigation
    {
        key = 'h',
        mods = 'CTRL|SHIFT',
        action = act.ActivatePaneDirection 'Left',
    },
    {
        key = 'j',
        mods = 'CTRL|SHIFT',
        action = act.ActivatePaneDirection 'Down',
    },
    {
        key = 'k',
        mods = 'CTRL|SHIFT',
        action = act.ActivatePaneDirection 'Up',
    },
    {
        key = 'l',
        mods = 'CTRL|SHIFT',
        action = act.ActivatePaneDirection 'Right',
    },

    -- Tabs
    {
        key = 't',
        mods = 'CTRL|SHIFT',
        action = act.SpawnTab 'CurrentPaneDomain',
    },
    {
        key = 'w',
        mods = 'CTRL|SHIFT',
        action = act.CloseCurrentTab { confirm = false },
    },

    -- Splits
    {
        key = 'd',
        mods = 'CTRL|SHIFT',
        action = act.SplitHorizontal {
            domain = 'CurrentPaneDomain',
        },
    },
    {
        key = 'f',
        mods = 'CTRL|SHIFT',
        action = act.SplitVertical {
            domain = 'CurrentPaneDomain',
        },
    },

    -- Clipboard
    {
        key = 'c',
        mods = 'CTRL|SHIFT',
        action = act.CopyTo 'Clipboard',
    },
    {
        key = 'v',
        mods = 'CTRL|SHIFT',
        action = act.PasteFrom 'Clipboard',
    },

    -- Reload
    {
        key = 'r',
        mods = 'CTRL|SHIFT',
        action = act.ReloadConfiguration,
    },
}

return configocal wezterm = require 'wezterm'
local mux = wezterm.mux
local act = wezterm.action

local config = wezterm.config_builder()

-- =========================================================
-- WSL2 / ZSH
-- =========================================================

config.default_prog = { 'wsl.exe', '--cd', '~' }

-- =========================================================
-- STARTUP / FULLSCREEN
-- =========================================================

wezterm.on('gui-startup', function(cmd)
    local tab, pane, window = mux.spawn_window(cmd or {})
    window:gui_window():toggle_fullscreen()
end)

-- =========================================================
-- WINDOW
-- =========================================================

config.window_close_confirmation = 'NeverPrompt'
config.window_decorations = 'RESIZE'

config.window_background_opacity = 0.80
config.win32_system_backdrop = 'Acrylic'

config.window_padding = {
    left = 10,
    right = 10,
    top = 5,
    bottom = 5,
}

config.adjust_window_size_when_changing_font_size = false

-- =========================================================
-- FONTS
-- =========================================================

-- Uncomment when installed on Windows.
-- config.font = wezterm.font('MonoLisa Nerd Font Mono')

-- config.font_rules = {
--     {
--         italic = true,
--         intensity = 'Normal',
--         font = wezterm.font('Maple Mono NF', {
--             italic = true,
--         }),
--     },
-- }

config.font_size = 18
config.line_height = 1.0

config.harfbuzz_features = {
    'liga=1',
    'ss02=1',
    'ss03=1',
}

-- =========================================================
-- CATPPUCCIN MOCHA
-- =========================================================

config.color_scheme = 'Catppuccin Mocha'

config.colors = {
    split = '#45475A',

    tab_bar = {
        background = '#1E1E2E',

        active_tab = {
            bg_color = '#1E1E2E',
            fg_color = '#B4BEFE',
        },

        inactive_tab = {
            bg_color = '#1E1E2E',
            fg_color = '#45475A',
        },

        inactive_tab_hover = {
            bg_color = '#1E1E2E',
            fg_color = '#CDD6F4',
        },

        new_tab = {
            bg_color = '#1E1E2E',
            fg_color = '#6C7086',
        },
    },
}

-- =========================================================
-- CURSOR
-- =========================================================

config.default_cursor_style = 'SteadyBlock'
config.hide_mouse_cursor_when_typing = true

-- =========================================================
-- TAB BAR
-- =========================================================

config.enable_tab_bar = true
config.hide_tab_bar_if_only_one_tab = false
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false

config.show_new_tab_button_in_tab_bar = false
config.show_tab_index_in_tab_bar = false

config.tab_max_width = 32

wezterm.on('format-tab-title', function(tab, tabs, panes, cfg, hover, max_width)
    local background = '#1E1E2E'
    local foreground = '#45475A'

    if tab.is_active then
        foreground = '#B4BEFE'
    elseif hover then
        foreground = '#CDD6F4'
    end

    local title = tab.tab_title

    if not title or title == '' then
        title = tab.active_pane.title
    end

    title = wezterm.truncate_right(title or '', 18)

    local index = tostring(tab.tab_index + 1)
    local text = ' ' .. index .. ' 󰓩 ' .. title .. ' '

    if tab.is_active then
        return {
            { Background = { Color = background } },
            { Foreground = { Color = foreground } },
            { Text = '' },

            { Background = { Color = foreground } },
            { Foreground = { Color = '#45475A' } },
            { Text = text },

            { Background = { Color = background } },
            { Foreground = { Color = foreground } },
            { Text = ' ' },
        }
    end

    return {
        { Background = { Color = background } },
        { Foreground = { Color = foreground } },
        { Text = text },
    }
end)

-- =========================================================
-- RIGHT STATUS
-- =========================================================

wezterm.on('update-status', function(window, pane)
    local active_tab = window:active_tab()
    local pane_count = 1

    if active_tab then
        pane_count = #active_tab:panes()
    end

    window:set_right_status(wezterm.format {
        { Foreground = { Color = '#45475A' } },
        { Text = '  ' .. pane_count .. ' ' },
    })
end)

-- =========================================================
-- TERMINAL
-- =========================================================

config.scrollback_lines = 5000
config.use_dead_keys = false

-- =========================================================
-- LEADER
-- =========================================================

config.leader = {
    key = 'Space',
    mods = 'CTRL',
    timeout_milliseconds = 1000,
}

config.disable_default_key_bindings = false

-- =========================================================
-- KEYBINDINGS
-- =========================================================

config.keys = {
    -- Fullscreen
    {
        key = 'Enter',
        mods = 'ALT',
        action = act.ToggleFullScreen,
    },

    -- Kitty-style pane navigation
    {
        key = 'h',
        mods = 'CTRL|SHIFT',
        action = act.ActivatePaneDirection 'Left',
    },
    {
        key = 'j',
        mods = 'CTRL|SHIFT',
        action = act.ActivatePaneDirection 'Down',
    },
    {
        key = 'k',
        mods = 'CTRL|SHIFT',
        action = act.ActivatePaneDirection 'Up',
    },
    {
        key = 'l',
        mods = 'CTRL|SHIFT',
        action = act.ActivatePaneDirection 'Right',
    },

    -- Tabs
    {
        key = 't',
        mods = 'CTRL|SHIFT',
        action = act.SpawnTab 'CurrentPaneDomain',
    },
    {
        key = 'w',
        mods = 'CTRL|SHIFT',
        action = act.CloseCurrentTab { confirm = false },
    },

    -- Splits
    {
        key = 'd',
        mods = 'CTRL|SHIFT',
        action = act.SplitHorizontal {
            domain = 'CurrentPaneDomain',
        },
    },
    {
        key = 'f',
        mods = 'CTRL|SHIFT',
        action = act.SplitVertical {
            domain = 'CurrentPaneDomain',
        },
    },

    -- Clipboard
    {
        key = 'c',
        mods = 'CTRL|SHIFT',
        action = act.CopyTo 'Clipboard',
    },
    {
        key = 'v',
        mods = 'CTRL|SHIFT',
        action = act.PasteFrom 'Clipboard',
    },

    -- Reload
    {
        key = 'r',
        mods = 'CTRL|SHIFT',
        action = act.ReloadConfiguration,
    },
}

return config
