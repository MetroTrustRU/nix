{ pkgs, ... }:

{
  home.username = "metro";
  home.homeDirectory = "/home/metro";

  home.packages = with pkgs; [
    fish
    fastfetch
    matugen
    hyprland
    waybar
    rofi
    hyprlock
    kitty
    firefox
    nvim
    # v2rayn — приложение только для Windows, нативно на NixOS нет.
    # Для Linux используйте пакет v2ray или v2ray-core, если нужен прокси.
  ];

  # --- Fish ---
  programs.fish.enable = true;
  programs.fish.defaultShell = true;
  programs.fish.configuration = ''
    set -gx EDITOR nvim
    set -gx VISUAL nvim
    alias ll 'ls -la'
    fastfetch
  '';

  # --- Hyprland (Lua конфиг, актуальный синтаксис) ---
  home.file.".config/hypr/hyprland.lua".text = ''
    -- Hyprland Lua config (актуальный синтаксис)
    -- Запуск: hyprland -c ~/.config/hypr/hyprland.lua (если поддерживается вашей сборкой)

    hl.monitor({
        output   = "preferred",
        mode     = "auto",
        position = "auto",
        scale    = 1,
    })

    hl.input({
        follow_mouse = 1,
        touchpad = {
            natural_scroll = true,
            tap_to_click = true,
        },
    })

    hl.config({
        general = {
            gaps_in = 5,
            gaps_out = 10,
            border_size = 2,
            col = {
                active_border   = { colors = {"rgba(00ff00ff)", "rgba(0000ffff)"}, angle = 45 },
                inactive_border = "rgba(595959aa)",
            },
            layout = "dwindle",
        },
        decoration = {
            rounding = 5,
            col = {
                shadow = "#000000aa",
            },
            shadow = {
                range = 4,
                render_power = 3,
            },
        },
        blur = {
            enabled = true,
            size = 3,
            passes = 1,
        },
        animations = {
            enabled = true,
        },
        dwindle = {
            pseudotile = true,
            preserve_split = false,
        },
        misc = {
            force_default_wallpaper = 0,
            enable_echo = 1,
            hide_cursor_touch = true,
        },
    })

    hl.animation({
        leaf = "windows",
        enabled = true,
        speed = 7,
        bezier = "default",
    })

    hl.animation({
        leaf = "fade",
        enabled = true,
        speed = 7,
        bezier = "default",
    })

    hl.animation({
        leaf = "workspaces",
        enabled = true,
        speed = 6,
        bezier = "default",
    })

    hl.bind("SUPER + Return", hl.dsp.exec_cmd("kitty"))
    hl.bind("SUPER + Q", hl.dsp.exec_cmd("firefox"))
    hl.bind("SUPER + E", hl.dsp.exec_cmd("hyprlock"))
    hl.bind("SUPER + R", hl.dsp.exec_cmd("rofi -show drun"))
    hl.bind("SUPER + C", hl.dsp.killactive())
    hl.bind("SUPER + V", hl.dsp.togglefloating())
    hl.bind("SUPER + E", hl.dsp.exit())

    hl.workspace({
        name = "1:default",
    })
    hl.workspace({
        name = "2:web",
    })
    hl.workspace({
        name = "3:code",
    })
    hl.workspace({
        name = "4:chat",
    })
    hl.workspace({
        name = "5:media",
    })
  '';

  # --- Waybar ---
  home.file.".config/waybar/config".text = ''
    {
        "layer": "top",
        "position": "top",
        "height": 30,
        "spacing": 4,
        "modules-left": ["hyprland/workspaces"],
        "modules-center": ["clock"],
        "modules-right": ["network", "bluetooth", "battery", "tray"],
        "hyprland/workspaces": {
            "format": "{name}"
        },
        "clock": {
            "format": "{:%H:%M %d.%m.%Y}",
            "timezone": "Europe/Moscow"
        },
        "network": {
            "format-wifi": "{essid} ({signalStrength}%)",
            "format-ethernet": "Wired",
            "format-disconnected": "Disconnected"
        },
        "battery": {
            "format": "{capacity}% {icon}",
            "format-icons": ["", "", "", "", ""]
        }
    }
  '';

  home.file.".config/waybar/style.css".text = ''
    * {
        font-family: "JetBrainsMono Nerd Font";
        font-size: 12px;
    }
    window#waybar {
        background-color: #1e1e2e;
        color: #cdd6f4;
    }
  '';

  # --- Rofi ---
  home.file.".config/rofi/config.rasi".text = ''
    configuration {
        modi: "drun,run";
        font: "JetBrainsMono Nerd Font 10";
        show-icons: true;
        icon-theme: "Papirus";
    }
  '';

  # --- Hyprlock ---
  home.file.".config/hypr/hyprlock.conf".text = ''
    background-color = 000000ff
    fade-in-timeout = 300
    inner-color = 000000ff
    outer-color = 000000ff
  '';

  # --- Fastfetch ---
  home.file.".config/fastfetch/config.jsonc".text = ''
    {
        "logo": {
            "source": "auto",
            "width": 40,
            "height": 20
        },
        "modules": [
            "Title",
            "OS",
            "Host",
            "Kernel",
            "Uptime",
            "Packages",
            "Shell",
            "DE",
            "WM",
            "CPU",
            "GPU",
            "Memory",
            "Battery",
            "Disk",
            "LocalIP",
            "PublicIP"
        ]
    }
  '';
}
