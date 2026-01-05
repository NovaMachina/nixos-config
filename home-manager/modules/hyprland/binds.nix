{ pkgs, ... }:

{
  wayland.windowManager.hyprland.settings = {
    bind = [
      "$mainMod SHIFT, Return, exec, $terminal"
      "$mainMod SHIFT, C, killactive,"
      "$mainMod SHIFT, Q, exit,"
      "$mainMod,       R, exec, $fileManager"
      "$mainMod,       F, togglefloating,"   
      "$mainMod,       D, exec, $menu --show drun"   
      "$mainMod,       P, pin,"   
      "$mainMod,       J, togglesplit,"   
      "$mainMod,       E, exec, bemoji -cn"
      "$mainMod,       V, exec, cliphist list | $menu --dmenu | cliphist decode | wl-copy"
      "$mainMod,       B, exec, pkill -SIGUSR2 waybar"
      "$mainMod SHIFT, B, exec, pkill -SIGUSR1 waypar"
      "$mainMod        L, exec, loginctl lock-session"
      "$mainMod        P, exec, hyprpicker -an"
      "$mainMod        N, exec, swaync-client -t"
      ", Print, exec, grimblast --notify --freeze copysave area"

      # Moving focus
      "$mainMod, left, movefocus, l"
      "$mainMod, right, movefocus, r"
      "$mainMod, up, movefocus, u"
      "$mainMod, down, movefocus, d"
