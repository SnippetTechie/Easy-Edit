#!/bin/bash
# install.sh: put the video styles into Claude Code. Safe to run again (it updates what is there).
#
#   ./install.sh                      every style
#   ./install.sh NAME [NAME ...]      only these, plus the helpers they need
#   ./install.sh --list               the names
#   ./install.sh --skills-only ...    copy the files, skip the Python and HyperFrames setup
#
#   CLAUDE_SKILLS_DIR   where skills go   (default ~/.claude/skills)
#   REELS_HOME          where projects go (default ~/reels)
set -euo pipefail
cd "$(dirname "$0")"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"; WORK="${REELS_HOME:-$HOME/reels}"; VENV="$HOME/.cache/easy-edit/venv"
SETUP=1; NAMES=()
case "$(uname)" in MINGW*|MSYS*|CYGWIN*) WIN=1;; *) WIN=0;; esac
# On Windows "python3" is often a shortcut to the Store, so take the first one that really runs.
SYSPY=""; for c in python3 python py; do "$c" -c "import json" >/dev/null 2>&1 && SYSPY=$c && break; done
[ -n "$SYSPY" ] || { echo "missing Python. Mac: xcode-select --install   Linux: apt install python3   Windows: winget install Python.Python.3.12"; exit 1; }
for a in "$@"; do case "$a" in
  --list) "$SYSPY" -c 'import json
g=None
for n,s in json.load(open("skills.json"))["skills"].items():
    if s["group"]!=g: g=s["group"]; print("\n"+g)
    print("  "+n)'; exit 0;;
  --skills-only) SETUP=0;;
  -h|--help) sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'; exit 0;;
  -*) echo "unknown option $a (try --help)"; exit 1;;
  *) NAMES+=("$a");;
esac; done

LIST=$("$SYSPY" - ${NAMES[@]+"${NAMES[@]}"} <<'PY'
import json, sys
d = json.load(open("skills.json")); S = d["skills"]; want = sys.argv[1:] or list(S); out = list(d["always"])
bad = [n for n in want if n not in S and n not in out]
if bad: sys.exit("no style called " + ", ".join(bad) + ". Run ./install.sh --list")
def add(n):
    if n in out: return
    out.append(n)
    for k in S[n]["needs"]: add(k)
for n in want: add(n)
print("\n".join(out))
PY
)
LIST=${LIST//$'\r'/}

mkdir -p "$DEST" "$WORK"
STAMP=".installed-by-easy-edit"
for n in $LIST; do
  if [ -e "$DEST/$n" ] && [ ! -e "$DEST/$n/$STAMP" ]; then echo "skipped $n: $DEST/$n is already there and did not come from this repo. Move it away to install this one."; continue; fi
  rm -rf "$DEST/$n.new"; cp -R "skills/$n" "$DEST/$n.new"; touch "$DEST/$n.new/$STAMP"
  rm -rf "$DEST/$n"; mv "$DEST/$n.new" "$DEST/$n"; echo "installed $n"
done
[ "$SETUP" = 1 ] || exit 0

echo; MISSING=0
need() { command -v "$1" >/dev/null || { echo "missing $1: $2"; MISSING=1; }; }
if [ "$WIN" = 1 ]; then FF="winget install Gyan.FFmpeg"; ND="winget install OpenJS.NodeJS.LTS"; UV="winget install astral-sh.uv"
elif [ "$(uname)" = Darwin ]; then FF="brew install ffmpeg"; ND="brew install node"; UV="brew install uv"
else FF="apt install ffmpeg"; ND="see nodejs.org"; UV="curl -LsSf https://astral.sh/uv/install.sh | sh"; fi
need ffmpeg "$FF"; need ffprobe "$FF"; need node "$ND (22 or newer)"
[ "$(uname)" = Darwin ] && need swiftc "xcode-select --install (used to cut people out of their background)"
[ "$(uname)" = Darwin ] || echo "note: this is not a Mac. museum-poster-reel and paper-cutout-explainer work here. Styles that cut the speaker out of the background need macOS."

# Windows keeps Python in Scripts/. A small bin/python there lets every style use one path, and makes Python read files as UTF-8.
REALPY="$VENV/bin/python"; [ "$WIN" = 0 ] || REALPY="$VENV/Scripts/python.exe"
shim() {
  [ "$WIN" = 1 ] || return 0
  mkdir -p "$VENV/bin"; printf '#!/bin/bash\nexport PYTHONUTF8=1\nexec "$(dirname "$0")/../Scripts/python.exe" "$@"\n' > "$VENV/bin/python"; chmod +x "$VENV/bin/python"
}
if ! "$VENV/bin/python" -c "import cv2, mediapipe, faster_whisper, scipy, fontTools, PIL" 2>/dev/null; then
  echo "setting up Python in $VENV (a few minutes, once)"
  if command -v uv >/dev/null; then uv venv -q --clear --python 3.11 "$VENV"; shim; uv pip install -q --python "$REALPY" -r requirements.txt
  else
    PY=""; for c in python3.12 python3.11 python3.10 "$SYSPY"; do "$c" -c 'import sys; sys.exit(not (3, 10) <= sys.version_info[:2] <= (3, 12))' >/dev/null 2>&1 && PY=$c && break; done
    if [ -n "$PY" ]; then "$PY" -m venv --clear "$VENV" && shim && "$VENV/bin/python" -m pip install -q -U pip && "$VENV/bin/python" -m pip install -q -r requirements.txt
    else echo "missing Python 3.10 to 3.12: $UV   then run this again"; MISSING=1; fi
  fi
fi
if command -v npx >/dev/null; then echo "installing the HyperFrames skills (the renderer the styles use)"; npx --yes hyperframes@0.10.41 skills || { echo "HyperFrames skills did not install. Run:  npx hyperframes@0.10.41 skills"; MISSING=1; }; fi

echo; if [ "$MISSING" = 0 ]; then echo "Ready. Start Claude Code and say, for example:"; else echo "Install what is listed as missing above, then run this again. After that, start Claude Code and say, for example:"; fi
echo '  /easy-edit Make a museum-poster-reel about putting your phone down. No voice, just music.'
echo "If Claude Code is already open, restart it so it finds the new command."
echo "Projects go in $WORK."
