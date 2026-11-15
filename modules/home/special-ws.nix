{ pkgs, ... }:
let
  specialWs = pkgs.writeShellScriptBin "special-ws" ''
  jq=${pkgs.jq}/bin/jq

  if [ "$1" = "cycle" ]; then
    cur=$(hyprctl monitors -j | $jq -r '.[] | select(.focused) | .specialWorkspace.name')
    all=$(hyprctl workspaces -j | $jq '[.[].name | select(startswith("special:"))] | sort')
    target=$($jq -nr --arg cur "$cur" --argjson all "$all" '
      if ($all | length) == 0 then empty
      elif $cur == "" then $all[0]
      else (($all | index($cur)) as $i
        | if $i == null or $i + 1 >= ($all | length) then $cur else $all[$i + 1] end)
      end | sub("special:"; "")')
    [ -n "$target" ] || target=magic
    hyprctl dispatch "hl.dsp.workspace.toggle_special(\"$target\")"
    exit 0
  fi
  
  if [ "$1" = "sendcycle" ]; then
    cur=$(hyprctl activewindow -j | $jq -r '.workspace.name // ""')
    [ -n "$cur" ] || exit 0
    all=$(hyprctl workspaces -j | $jq '[.[].name | select(startswith("special:"))] | sort')
    target=$($jq -nr --arg cur "$cur" --argjson all "$all" '
      if ($cur | startswith("special:")) then
        (($all | index($cur)) as $i
          | if $i == null or $i + 1 >= ($all | length) then "" else $all[$i + 1] end)
      elif ($all | length) == 0 then "special:magic"
      else $all[0]
      end')
    if [ -n "$target" ]; then
      hyprctl dispatch "hl.dsp.window.move({ workspace = \"$target\" })"
    else
      ws=$(hyprctl monitors -j | $jq '.[] | select(.focused) | .activeWorkspace.id')
      hyprctl dispatch "hl.dsp.window.move({ workspace = $ws })"
    fi
    exit 0
  fi
  
  list=$(hyprctl workspaces -j | $jq -r '.[].name | select(startswith("special:")) | sub("special:"; "")')
  name=$(printf '%s' "$list" | rofi -dmenu -i -matching fuzzy -p "special")
  [ -n "$name" ] || exit 0
  case "$1" in
    send) hyprctl dispatch "hl.dsp.window.move({ workspace = \"special:$name\" })" ;;
    *)    hyprctl dispatch "hl.dsp.workspace.toggle_special(\"$name\")" ;;
  esac
'';
in
{
  home.packages = [ specialWs ];
}
