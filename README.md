# Easy Edit

**Edit videos by describing them.** Easy Edit is a set of 34 skills for [Claude Code](https://claude.com/claude-code): 32 video styles and 2 shared helpers. Give it a clip or a script, name a style, and it handles the edit through to a rendered file.

```text
Edit ~/Movies/clip.mp4 in the giant-text-behind-head style
```

The styles cover vertical reels, podcast clips, faceless explainers and full YouTube edits. Graphics are built in code and rendered with [HyperFrames](https://www.npmjs.com/package/hyperframes) and ffmpeg, so you can change a word, a colour or a scene and render again.

## Quick start

```bash
git clone https://github.com/SnippetTechie/Easy-Edit.git
cd Easy-Edit
./install.sh
```

Then start Claude Code and ask for a video. Projects are saved in `~/reels`.

| Command | What it does |
|---|---|
| `./install.sh` | Installs every style and sets up the tools |
| `./install.sh glowing-keywords` | Installs one style, plus the helpers it needs |
| `./install.sh --list` | Lists the style names |
| `./install.sh --skills-only` | Copies the skills and skips the Python and HyperFrames setup |

Run it again after a `git pull` to update. It won't overwrite a skill of the same name that came from somewhere else.

## Requirements

- Claude Code
- macOS for the full set. Styles that cut the speaker out of the background use Apple Vision.
- Node 22 or newer, and `ffmpeg`
- Python 3.10 to 3.12, or [`uv`](https://docs.astral.sh/uv/)
- Xcode command line tools: `xcode-select --install`
- Google Chrome, for some styles

**On Linux**, these styles list support: `clean-grey-explainer`, `dreamy-landscape-explainer`, `faceless-broll-reel`, `museum-poster-reel`, `podcast-clip-styles` and `product-launch-promo`.

**On Windows**, the installer and styles are not supported natively.

Each skill's `SKILL.md` lists its exact needs.

## Starter reels

Example reels, each with the prompt that made it, are coming soon. Until then, try one of these:

```text
Turn ~/Movies/tools.mp4 into a reel with a numbered list above my head
```

```text
Find the best moments in ~/Movies/podcast.mp4 and make vertical clips with captions
```

```text
Make a clean faceless explainer about how password managers work
```

```text
Edit my YouTube video ~/Movies/raw.mp4 and cut away to each website when I mention it
```

You can name a style or describe the look you want.

## The styles

### On camera, vertical (9:16)

| Style | What you get |
|---|---|
| [`big-word-app-cards`](skills/big-word-app-cards) | One huge word at a time above the head, with app cards and logos popping in |
| [`black-stage-pop-out`](skills/black-stage-pop-out) | Graphics on a black stage, with your head breaking out of a window below |
| [`chrome-serif-text`](skills/chrome-serif-text) | Large chrome italic words on the wall behind you |
| [`dark-spotlight-text`](skills/dark-spotlight-text) | A dark room, one top light and bold words behind your hair |
| [`demo-board-shorts`](skills/demo-board-shorts) | Recreated app demos on a white board above you |
| [`giant-text-behind-head`](skills/giant-text-behind-head) | A fast reel with a giant headline stacked behind your head |
| [`glass-ui-graphics`](skills/glass-ui-graphics) | Glass objects and colour worlds, half speaker and half graphics |
| [`glowing-keywords`](skills/glowing-keywords) | Glowing keywords and light trails on what looks like one uncut shot |
| [`gradient-backdrop-explainer`](skills/gradient-backdrop-explainer) | A dark gradient behind you that opens out into app screens |
| [`long-video-to-reels`](skills/long-video-to-reels) | The best moments of a long video, cut into captioned reels |
| [`numbered-list-overlay`](skills/numbered-list-overlay) | A numbered list above your head that fills in as you talk |
| [`paper-pop-out`](skills/paper-pop-out) | Your head popping out of white paper, with fast b-roll |
| [`scrapbook-collage`](skills/scrapbook-collage) | Paper collage scenes with polaroids and notebook pages |
| [`split-screen-whiteboard`](skills/split-screen-whiteboard) | An animated whiteboard on top, you on the bottom |
| [`stacked-word-captions`](skills/stacked-word-captions) | Plain white captions, one word at a time or stacked |
| [`video-on-top-reaction`](skills/video-on-top-reaction) | Real clips on top while you explain them below |

### Podcast clips

| Style | What you get |
|---|---|
| [`podcast-clip-styles`](skills/podcast-clip-styles) | A short designed film from a podcast or interview, 16:9 or 9:16 |

### Faceless

| Style | What you get |
|---|---|
| [`clean-grey-explainer`](skills/clean-grey-explainer) | A clean explainer on light grey with floating cards and logos |
| [`dreamy-landscape-explainer`](skills/dreamy-landscape-explainer) | How-to steps on glass cards over storybook landscapes |
| [`faceless-broll-reel`](skills/faceless-broll-reel) | A listicle or a desk of screens over quiet b-roll |
| [`feature-news-reel`](skills/feature-news-reel) | A researched explainer about a new feature or launch |
| [`museum-poster-reel`](skills/museum-poster-reel) | Museum posters with gold objects coming to life |
| [`narrated-motion-graphics`](skills/narrated-motion-graphics) | A script turned into motion graphics timed to the voice |
| [`paper-cutout-explainer`](skills/paper-cutout-explainer) | A handmade paper stop-motion explainer |
| [`product-launch-promo`](skills/product-launch-promo) | A promo with big headlines and product screens that build themselves |
| [`saas-product-demo`](skills/saas-product-demo) | A teaser, demo or ad made from your app's real interface |

### YouTube, wide (16:9)

| Style | What you get |
|---|---|
| [`flower-collage-intro`](skills/flower-collage-intro) | A dense paper and flower collage intro |
| [`youtube-broll-edit`](skills/youtube-broll-edit) | Cutaways to the real page or app as you mention it |
| [`youtube-full-edit`](skills/youtube-full-edit) | A full edit from raw recording to finished video and subtitles |
| [`youtube-hook-intro`](skills/youtube-hook-intro) | A fast opening hook of 15 to 40 seconds |
| [`youtube-simple-cuts`](skills/youtube-simple-cuts) | Tight cuts with a raw feel, plus subtitles and chapters |
| [`youtube-split-captions`](skills/youtube-split-captions) | A course look with key phrases on both sides of your face |

### Helpers

| Skill | What it does |
|---|---|
| [`motion-toolkit`](skills/motion-toolkit) | Springs, camera moves, text animation and shader looks used by other styles |
| [`reels-shared`](skills/reels-shared) | Word timings, speaker cutouts, safe-area checks, sounds, music and film burns |

## Optional API keys

Some optional features use an outside service. Set only the keys you need, and keep them out of the repo.

| Variable | Used for |
|---|---|
| `GEMINI_API_KEY` or `OPENAI_API_KEY` | Making pictures with an image model |
| `ELEVENLABS_API_KEY` | Making a voiceover in `clean-grey-explainer` and `product-launch-promo` |
| `GIPHY_API_KEY` | Fetching GIFs in `long-video-to-reels` |

## What's in the repo

```text
install.sh         installs the skills and their tools
skills.json        style groups, and which helpers each style needs
requirements.txt   Python packages
skills/<name>/     one folder per skill; start with its SKILL.md
```

## Third-party material

Fonts and adapted code keep their own licences, stored beside them in each skill. Product logos belong to their owners. Use footage, music and clips only when you have the right to.
