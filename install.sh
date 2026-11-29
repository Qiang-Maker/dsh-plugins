#!/usr/bin/env bash
# 按 plugins.json 安装 DSH UI 插件（macOS / Linux）
#   bash install.sh --list
#   bash install.sh --plugin dsh-client-ui-quote
#   bash install.sh --category annotate
set -euo pipefail

PROFILE="desktop"
ACTION=""
TARGET=""

while [ $# -gt 0 ]; do
  case "$1" in
    --list) ACTION="list"; shift ;;
    --all) ACTION="all"; shift ;;
    --plugin) ACTION="plugin"; TARGET="$2"; shift 2 ;;
    --category) ACTION="category"; TARGET="$2"; shift 2 ;;
    --profile) PROFILE="$2"; shift 2 ;;
    -h|--help) sed -n '2,6p' "$0"; exit 0 ;;
    *) echo "未知参数：$1"; exit 1 ;;
  esac
done

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CATALOG="$DIR/plugins.json"
[ -f "$CATALOG" ] || { echo "找不到 plugins.json"; exit 1; }

if command -v node >/dev/null 2>&1; then JSON="node"
elif command -v python3 >/dev/null 2>&1; then JSON="python3"
else echo "需要 node 或 python3 来解析 plugins.json"; exit 1; fi

read_json() {
  if [ "$JSON" = "node" ]; then
    node -e "const c=require('$CATALOG');const a=process.argv[1];const t=process.argv[2]||'';const rows=a==='list'?c.plugins.map(p=>[p.id,p.version,p.category]):c.plugins.filter(p=>a==='all'||(a==='plugin'&&(p.id===t||p.install===t))||(a==='category'&&p.category===t)).map(p=>[p.id,p.version,p.category,p.install]);rows.forEach(r=>console.log(r.join('|')));" "$1" "$2"
  else
    python3 - "$CATALOG" "$1" "$2" <<'PY'
import json,sys
path,mode,target=sys.argv[1],sys.argv[2],sys.argv[3] if len(sys.argv)>3 else ""
c=json.load(open(path,encoding="utf-8"))
if mode=="list":
    for p in c["plugins"]: print("|".join([p["id"],p["version"],p["category"]]))
else:
    for p in c["plugins"]:
        if mode=="all" or (mode=="plugin" and target in (p["id"],p["install"])) or (mode=="category" and p["category"]==target):
            print("|".join([p["id"],p["version"],p["category"],p["install"]]))
PY
  fi
}

if [ "$ACTION" = "list" ]; then
  printf '%-38s %-8s %s\n' "插件" "版本" "分类"
  read_json list | while IFS='|' read -r id ver cat; do
    printf '%-38s %-8s %s\n' "$id" "$ver" "$cat"
  done
  exit 0
fi

if [ -z "$ACTION" ]; then
  echo "需要 --list / --all / --plugin <name> / --category <id> 之一"
  exit 1
fi

DSH_BIN="$(command -v dsh || true)"
COUNT=0
while IFS='|' read -r id ver cat spec; do
  COUNT=$((COUNT+1))
  echo "==> 安装 $id ($ver)"
  if [ -n "$DSH_BIN" ]; then
    "$DSH_BIN" plugin --profile "$PROFILE" add "$spec" || echo "!! $id 安装失败"
  else
    npx --yes -p '@deepseek-ai/dsh' dsh plugin --profile "$PROFILE" add "$spec" || echo "!! $id 安装失败"
  fi
done < <(read_json "$ACTION" "$TARGET")

[ "$COUNT" -eq 0 ] && echo "没有匹配的条目"
echo "完成。bundle 类插件请重启 DSH。"
