#!/usr/bin/env bash
# 重新生成官网配图：所有图片都是「HTML + Chromium 截图」得到的。
# 依赖：chromium（或 chromium-browser / google-chrome）
set -euo pipefail

cd "$(dirname "$0")/.."
ART="$PWD/art"
OUT="$PWD/assets/img"
mkdir -p "$OUT"

CHROME="${CHROME:-}"
if [ -z "$CHROME" ]; then
  for c in chromium chromium-browser google-chrome google-chrome-stable; do
    if command -v "$c" >/dev/null 2>&1; then CHROME="$c"; break; fi
  done
fi
[ -n "$CHROME" ] || { echo "未找到 Chromium / Chrome 可执行文件，可用 CHROME=/path/to/chrome 指定" >&2; exit 1; }

shot() { # name width height scale url
  local name="$1" w="$2" h="$3" scale="$4" url="$5"
  echo "→ $name (${w}x${h} @${scale}x)"
  "$CHROME" --headless --no-sandbox --disable-gpu --hide-scrollbars \
    --force-device-scale-factor="$scale" --window-size="$w,$h" \
    --virtual-time-budget=10000 --timeout=5000 --run-all-compositor-stages-before-draw \
    --default-background-color=00000000 \
    --screenshot="$OUT/$name" "$url" >/dev/null 2>&1
}

shot hero-light.png    1000 700 1.5 "file://$ART/hero.html"
shot hero-dark.png     1000 700 1.5 "file://$ART/hero.html?theme=dark"
shot phone.png          480 760 1.5 "file://$ART/phone.html"
shot detail.png        1000 690 1.5 "file://$ART/detail.html"
shot architecture.png  1200 632 1.5 "file://$ART/architecture.html"
shot data-model.png    1000 632 1.5 "file://$ART/data-model.html"
shot deploy-paths.png  1160 620 1.5 "file://$ART/deploy-paths.html"
shot og.png            1200 630 1 "file://$ART/og.html"
shot apple-touch-icon.png 180 180 1 "file://$ART/icon.html"

echo "完成，输出目录：$OUT"
ls -lh "$OUT"/*.png | awk '{print "  " $5 "\t" $9}'
