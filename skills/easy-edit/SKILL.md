---
name: easy-edit
description: Make or edit a video from one prompt. Picks one of the 32 Easy Edit styles (or uses the one named), builds it, renders it and shows the finished file. Use for /easy-edit, "make a reel", "edit this clip", "make a faceless video", "cut my YouTube video", "clip this podcast", or any request for a finished video when no single style skill clearly fits. Covers vertical reels, podcast clips, faceless explainers, product demos and YouTube edits.
---

# Easy Edit

The person writes `/easy-edit` and says what they want. You are done when **they have a finished video file they can watch**, not a
plan, a project folder or a list of commands.

## 1. Check the setup

```bash
PY=~/.cache/easy-edit/venv/bin/python; S=~/.claude/skills
"$PY" -c "import cv2, numpy" && ls "$S/reels-shared/SKILL.md" && ffmpeg -version | head -1 && node --version
```

If any of it fails, tell the person what is missing and get their OK to run the repo's installer, which also names the exact install command for
their system. Use their existing clone of https://github.com/SnippetTechie/Easy-Edit if there is one:

```bash
bash install.sh
```

On Windows run every command in Git Bash (the Bash tool), never PowerShell.

## 2. Pick the style

Use the style they name. If they only describe a look, choose the closest one, say which in one line, and carry on. Ask only when they
gave no topic and no clip.

| They have | Styles |
|---|---|
| Only an idea or a script (no camera) | `museum-poster-reel`, `paper-cutout-explainer`, `dreamy-landscape-explainer`, `clean-grey-explainer`, `product-launch-promo`, `feature-news-reel`, `faceless-broll-reel`, `narrated-motion-graphics`, `saas-product-demo` |
| A clip of themselves talking, for a vertical reel | `split-screen-whiteboard`, `black-stage-pop-out`, `numbered-list-overlay`, `gradient-backdrop-explainer`, `giant-text-behind-head`, `stacked-word-captions`, `video-on-top-reaction`, `dark-spotlight-text`, `glass-ui-graphics`, `big-word-app-cards`, `scrapbook-collage`, `glowing-keywords`, `chrome-serif-text`, `paper-pop-out`, `demo-board-shorts` |
| A long video to cut into reels, or a podcast | `long-video-to-reels`, `podcast-clip-styles` |
| A YouTube video (wide) | `youtube-full-edit`, `youtube-simple-cuts`, `youtube-broll-edit`, `youtube-hook-intro`, `youtube-split-captions`, `flower-collage-intro` |

**Not on a Mac?** Styles for someone on camera need Apple Vision. Say so before you start and offer the closest faceless style.
`museum-poster-reel` and `paper-cutout-explainer` have been rendered on Windows.

## 3. Build it

Read `~/.claude/skills/<style>/SKILL.md` and the docs it points to, then follow its steps. The person's words win over the style's defaults.

**No voice, just music.** Run `new` without `--narration`. The template's times fit a fast voice, so set your own:
about 0.25 to 0.3 seconds between words, then hold each finished line for at least 1 second and longer if it has more than six words.
Rebuild after changing times.

**Start from a worked example when it fits.** These two are complete and already timed for reading without a voice:

| Example | What it is |
|---|---|
| `museum-poster-reel/examples/phone-down/` | "Putting your phone down", six posters, music only |
| `paper-cutout-explainer/examples/film-editing/` | "How films were edited before computers", film strips behind the editor, music only |

To use one, run the style's `make.py new <name>`, copy the example's files into the new project (`still1.jpg` goes in `assets/img/`), and run
`make.py build <name>`. For the paper style, run `tools/filmstrips.py <name>` before the build if a wall of film strips is wanted. If the person's script matches the example word
for word, that is the finished edit: check it and render. Otherwise change the words, the times and the pictures to theirs.

**A voiceover.** In this order: a recording they give you, then the ElevenLabs connector if it is connected, then no voice. With ElevenLabs:
tell them it uses their credits, generate the narration once, download it into the project's `work/` folder straight away (its links expire), and
pass that file to the style as the narration. If it is not connected, the repo's README has the setup steps. Never ask for an API key in chat.

## 4. Check, render, show

1. Take still frames of every scene and look at them yourself. Fix cut-off, overlapping or misspelt words before rendering.
2. Render with the style's own command. If it has `--fast`, do that first and show it, then make the final. Rendering can take many
   minutes: run it in the background, one render at a time, and say roughly what is happening.
3. Look at frames from the **finished file**, and confirm its length, size and that it has sound.
4. **Show it.** Give the full path to the file, then open it in their player: `open FILE` on a Mac, `xdg-open FILE` on Linux,
   `cmd //c start "" "$(cygpath -w FILE)"` in Git Bash on Windows. If there is no desktop, send or attach the file instead.

Finish with the file, its length, the style used, and one or two things they could ask to change. Say what you did not check: the sound is measured,
not heard.
