#!/usr/bin/env bash
# /* ---- 💫 Matugen Color Picker with Rofi ---- */
# Extract 4 color candidates from wallpaper and show in Rofi

set -euo pipefail

wallpaper_path="${1:-}"

if [[ -z "$wallpaper_path" || ! -f "$wallpaper_path" ]]; then
  echo "Error: Invalid wallpaper path" >&2
  exit 1
fi

rofi_theme="${HOME}/.config/rofi/config-wallpaper.rasi"

# Step 1: Extract 4 source colors using --source-color-index + --dry-run (no TTY needed)
echo "Extracting color candidates..." >&2
declare -a colors=()

for i in 0 1 2 3; do
  color=$(matugen image "$wallpaper_path" --source-color-index "$i" -j hex --dry-run 2>/dev/null | \
    jq -r '.colors.primary.default.color // ""' 2>/dev/null || echo "")
  if [[ -n "$color" && "$color" =~ ^#[0-9a-fA-F]{6}$ ]]; then
    colors+=("$i:$color")
  fi
done

if [[ ${#colors[@]} -eq 0 ]]; then
  echo "Could not extract colors, using default..." >&2
  # matugen image "$wallpaper_path" --source-color-index 0 -t scheme-tonal-spot -m dark
  matugen image "$wallpaper_path" --source-color-index 0 -t scheme-monochrome -m dark
  exit 0
fi

# Step 2: Format for Rofi - show as "Index N  #XXXXXX"
rofi_input=""
for entry in "${colors[@]}"; do
  idx="${entry%%:*}"
  hex="${entry##*:}"
  rofi_input+="Color $((idx + 1))  $hex\n"
done

# Step 3: Show Rofi color picker
selected=$(echo -e "$rofi_input" | \
  rofi -i -dmenu \
    -p "✦ Select Color Scheme" \
    -config "$rofi_theme" \
    -selected-row 0 \
    2>/dev/null || echo "")

# Step 4: Extract index from selection (format: "Color N  #XXXXXX")
if [[ -z "$selected" ]]; then
  selected_index=0
else
  selected_num=$(echo "$selected" | grep -oP '(?<=Color )\d+' || echo "1")
  selected_index=$((selected_num - 1))
fi

echo "Selected index: $selected_index" >&2

# Step 5: Run matugen with selected color index (no TTY prompt)
matugen image "$wallpaper_path" --source-color-index "$selected_index" -t scheme-tonal-spot -m dark
# matugen image "$wallpaper_path" --source-color-index "$selected_index" -t scheme-monochrome -m dark




