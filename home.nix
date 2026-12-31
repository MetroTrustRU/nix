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

  # --- Hyprland (стандартный hyprland.conf) ---
  home.file.".config/hypr/hyprland.conf".text = ''
    monitor = ,preferred,auto,1

    input {
        follow_mouse = 1
        touchpad {
            natural_scroll = true
            tap-to-click = true
        }
    }

    general {
        gaps_in = 5
        gaps_out = 10
        border_size = 2
        col.active_border = rgba(00ff00ff) rgba(0000ffff) 45deg
        col.inactive_border = rgba(595959aa) rgba(595959aa) 45deg
        layout = dwindle
    }

    decoration {
        rounding = 5
        col.shadow = #000000aa
        shadow_range = 4
        shadow_render_power = 3
    }

    blur {
        enabled = true
        size = 3
        passes = 1
    }

    animations {
        enabled = true
        bezier = myBezier, 0.05, 0.9, 0.1, 1.05
        animation = windows, 1, 7, myBezier
        animation = windowsOut, 1, 7, default, popin 80%
        animation = border, 1, 10, default
        animation = fade, 1, 7, default
        animation = workspaces, 1, 6, default
    }

    dwindle {
        pseudotile = true
        preserve_split = false
    }

    misc {
        force_default_wallpaper = 0
        enable_echo = 1
        hide_cursor_touch = true
    }

    bind = SUPER, Return, exec, kitty
    bind = SUPER, Q, exec, firefox
    bind = SUPER, E, exec, hyprlock
    bind = SUPER, R, exec, rofi -show drun
    bind = SUPER, C, killactive,
    bind = SUPER, V, togglefloating,
    bind = SUPER, E, exit, exit

    workspace = 1:default
    workspace = 2:web
    workspace = 3:code
    workspace = 4:chat
    workspace = 5:media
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
