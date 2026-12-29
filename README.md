<p align="center"><img src="assets/banner.webp" width="100%" alt="Easy Edit: type one prompt, get a finished video"></p>

Easy Edit adds a `/easy-edit` command to [Claude Code](https://claude.com/claude-code). Tell it what you want and it writes the scenes, animates them, adds music and sound, and renders an MP4. There are 32 styles for reels, podcast clips, faceless explainers, product demos and YouTube videos.

<p align="center"><a href="#made-with-one-prompt"><b>Examples</b></a> &nbsp;•&nbsp; <a href="#install"><b>Install</b></a> &nbsp;•&nbsp; <a href="#add-a-voiceover-with-elevenlabs"><b>Voiceover</b></a> &nbsp;•&nbsp; <a href="#all-32-styles"><b>All 32 styles</b></a> &nbsp;•&nbsp; <a href="#if-something-goes-wrong"><b>Help</b></a></p>

## Made with one prompt

Each video came from the prompt beside it. Click a preview to watch it in full.

### Museum poster reel

<a href="https://cdn.jsdelivr.net/gh/SnippetTechie/Easy-Edit@main/result/vid1.mp4"><img align="left" src="result/vid1.webp" width="240" alt="A reel of museum-style posters: a gold magnet, a gold telephone, an hourglass, a framed bust and a waving dollar bill, each with one line about putting your phone down"></a>

**Prompt**

```text
/easy-edit Make a museum-poster-reel about putting
your phone down. No voice, just music. Hold every
poster long enough to read. Use the gold objects
that come with the style.

1. Your phone pulls you in.
2. It used to just ring when somebody
   really needed you.
3. Every scroll steals time you won't get back.
4. So be the one who hangs up
5. and spend that hour on your life,
6. because your attention is the only
   real currency.
```

<a href="https://cdn.jsdelivr.net/gh/SnippetTechie/Easy-Edit@main/result/vid1.mp4"><img src="assets/watch.svg" height="40" alt="Watch with sound"></a>

<br clear="all">

### Paper cutout explainer

<a href="https://cdn.jsdelivr.net/gh/SnippetTechie/Easy-Edit@main/result/vid2.mp4"><img align="left" src="result/vid2.webp" width="240" alt="A paper cutout film: a clock tower on torn paper, a film editor in front of a wall of film strips, a skyscraper in the clouds, a newspaper and an old television"></a>

**Prompt**

```text
/easy-edit Make a paper-cutout-explainer about how
films were edited before computers. No voice, just
music. Use the cutouts that come with the style, but
put a wall of old film strips behind the editor
instead of the green backdrop.

Every film was once cut by hand, with a blade
and tape. The editors used scissors. Every bad take
got cut out and dropped, and the good ones spun
on a reel.
Then stories began to climb, from street to sky.
TV came, and they said "Cinema is dead."
But look at the seats. We still come back for more.
```

<a href="https://cdn.jsdelivr.net/gh/SnippetTechie/Easy-Edit@main/result/vid2.mp4"><img src="assets/watch.svg" height="40" alt="Watch with sound"></a>

<br clear="all"><br>

Both prompts work without a camera, an API key or a paid image tool. A ready-timed project for each one is included, so your video should look very close to these, with small differences in timing and detail.

## Install

You need [Claude Code](https://claude.com/claude-code), [Node 22 or newer](https://nodejs.org), `ffmpeg`, and either [`uv`](https://docs.astral.sh/uv/) or Python 3.10 to 3.12.

**1. Install the tools**

| System | Command |
|---|---|
| Mac | `xcode-select --install`, then `brew install ffmpeg node uv` |
| Windows | `winget install Git.Git Gyan.FFmpeg OpenJS.NodeJS.LTS astral-sh.uv` |
| Linux | Install `git`, `ffmpeg`, Node 22 and `uv` with your package manager |

**2. Install Easy Edit.** On Windows, run this in **Git Bash**, not PowerShell.

```bash
git clone https://github.com/SnippetTechie/Easy-Edit.git
cd Easy-Edit
bash install.sh
```

**3. Restart Claude Code**, then type `/easy-edit` followed by what you want.

> [!TIP]
> **Prefer not to use a terminal?** Paste this into Claude Code: *Clone https://github.com/SnippetTechie/Easy-Edit, run its install.sh with bash, and tell me if anything is missing.*

## What happens after you press Enter

1. Claude picks the style you named, or the closest match to your description.
2. It builds the scenes and checks still frames for mistakes.
3. It renders the video and opens it for you.

Your video is saved in the `reels` folder in your home folder, under `<project>/final/final.mp4`. A quick preview, when the style has one, is in `<project>/renders/fast.mp4`.

> [!NOTE]
> Rendering happens on your computer and can take from a few minutes to much longer on an older one. Close heavy apps first.

To change something, just say so: *"make the last poster stay longer"* or *"use blue instead of orange"*.

### Write a prompt that works

- **Name a style** from the list below, or describe the look.
- **Give the exact words** you want on screen, one line per scene.
- **Say what you want to hear:** "no voice, just music", or "use my recording at `~/voice.mp3`".
- **Give the file path** if you're editing your own clip.

```text
/easy-edit Edit ~/Movies/clip.mp4 in the giant-text-behind-head style
```

## Add a voiceover with ElevenLabs

This is optional. Everything above works without it. If you want a narrator, connect [ElevenLabs](https://elevenlabs.io) and Claude can make the voice for you.

**1. Connect it.** Run this in your terminal:

```bash
claude mcp add --transport http --scope user elevenlabs https://api.elevenlabs.io/v1/mcp
```

**2. Sign in.** Open Claude Code, type `/mcp`, choose `elevenlabs` and sign in through your browser. There is no API key to copy.

**3. Ask for a voice in your prompt:**

```text
/easy-edit Make a paper-cutout-explainer about how coffee reached Europe.
Use ElevenLabs for the narration: a warm, calm storyteller, about 25 seconds.
```

Claude creates the narration, then times every word on screen to it.

If you use the Claude app, you can add the same address under **Settings > Connectors > Add custom connector** instead.

- Each voiceover uses credits from your ElevenLabs account.
- Already have a recording? Give its path in the prompt and skip ElevenLabs.
- Check your ElevenLabs plan's terms before using a voice commercially.

## Which styles work on your computer

| System | What works |
|---|---|
| Mac | Built for all 32 styles |
| Windows | `museum-poster-reel` and `paper-cutout-explainer` have been rendered. Other faceless styles are untested. |
| Linux | Several faceless styles list support, but it is untested |

Styles that show **you on camera** cut you out of the background with Apple Vision, so most of them need a Mac.

## All 32 styles

Click a group to open it.

<details open>
<summary><b>Faceless: start from an idea</b> (9 styles)</summary>

| Style | What you get |
|---|---|
| [`museum-poster-reel`](skills/museum-poster-reel) | Museum posters with gold objects coming to life |
| [`paper-cutout-explainer`](skills/paper-cutout-explainer) | A handmade paper stop-motion explainer |
| [`clean-grey-explainer`](skills/clean-grey-explainer) | A clean explainer on light grey with floating cards and logos |
| [`dreamy-landscape-explainer`](skills/dreamy-landscape-explainer) | How-to steps on glass cards over storybook landscapes |
| [`faceless-broll-reel`](skills/faceless-broll-reel) | A listicle or a desk of screens over quiet b-roll |
| [`feature-news-reel`](skills/feature-news-reel) | A researched explainer about a new feature or launch |
| [`narrated-motion-graphics`](skills/narrated-motion-graphics) | A script turned into motion graphics timed to the voice |
| [`product-launch-promo`](skills/product-launch-promo) | A promo with big headlines and product screens that build themselves |
| [`saas-product-demo`](skills/saas-product-demo) | A teaser, demo or ad made from your app's real interface |

</details>

<details>
<summary><b>On camera: vertical reels</b> (16 styles)</summary>

| Style | What you get |
|---|---|
| [`big-word-app-cards`](skills/big-word-app-cards) | One huge word at a time above the head, with app cards and logos |
| [`black-stage-pop-out`](skills/black-stage-pop-out) | Graphics on a black stage, with your head breaking out of a window |
| [`chrome-serif-text`](skills/chrome-serif-text) | Large chrome italic words on the wall behind you |
| [`dark-spotlight-text`](skills/dark-spotlight-text) | A dark room, one top light and bold words behind your hair |
| [`demo-board-shorts`](skills/demo-board-shorts) | Recreated app demos on a white board above you |
| [`giant-text-behind-head`](skills/giant-text-behind-head) | A fast reel with a giant headline stacked behind your head |
| [`glass-ui-graphics`](skills/glass-ui-graphics) | Glass objects and colour worlds, half speaker and half graphics |
| [`glowing-keywords`](skills/glowing-keywords) | Glowing keywords and light trails on what looks like one shot |
| [`gradient-backdrop-explainer`](skills/gradient-backdrop-explainer) | A dark gradient behind you that opens out into app screens |
| [`long-video-to-reels`](skills/long-video-to-reels) | The best moments of a long video, cut into captioned reels |
| [`numbered-list-overlay`](skills/numbered-list-overlay) | A numbered list above your head that fills in as you talk |
| [`paper-pop-out`](skills/paper-pop-out) | Your head popping out of white paper, with fast b-roll |
| [`scrapbook-collage`](skills/scrapbook-collage) | Paper collage scenes with polaroids and notebook pages |
| [`split-screen-whiteboard`](skills/split-screen-whiteboard) | An animated whiteboard on top, you on the bottom |
| [`stacked-word-captions`](skills/stacked-word-captions) | Plain white captions, one word at a time or stacked |
| [`video-on-top-reaction`](skills/video-on-top-reaction) | Real clips on top while you explain them below |

</details>

<details>
<summary><b>Podcasts</b> (1 style)</summary>

| Style | What you get |
|---|---|
| [`podcast-clip-styles`](skills/podcast-clip-styles) | A short designed film from a podcast or interview |

</details>

<details>
<summary><b>YouTube: wide</b> (6 styles)</summary>

| Style | What you get |
|---|---|
| [`flower-collage-intro`](skills/flower-collage-intro) | A dense paper and flower collage intro |
| [`youtube-broll-edit`](skills/youtube-broll-edit) | Cutaways to the real page or app as you mention it |
| [`youtube-full-edit`](skills/youtube-full-edit) | A full edit from raw recording to finished video and subtitles |
| [`youtube-hook-intro`](skills/youtube-hook-intro) | A fast opening hook of 15 to 40 seconds |
| [`youtube-simple-cuts`](skills/youtube-simple-cuts) | Tight cuts with a raw feel, plus subtitles and chapters |
| [`youtube-split-captions`](skills/youtube-split-captions) | A course look with key phrases on both sides of your face |

</details>

Three more skills support these: [`easy-edit`](skills/easy-edit) is the command itself, [`motion-toolkit`](skills/motion-toolkit) handles animation, and [`reels-shared`](skills/reels-shared) handles word timing, sound and music.

## If something goes wrong

| Problem | Try this |
|---|---|
| `/easy-edit` doesn't appear | Restart Claude Code. If it's still missing, run `bash install.sh` again and read the last lines. |
| "Missing ffmpeg" or "missing node" | Install it with the command shown, open a **new** terminal, and run the installer again. |
| The installer skipped a style | You already have a skill with that name from somewhere else. Move it out of `~/.claude/skills`, then run the installer again. |
| Rendering is slow or stops | Close other apps and ask for the fast preview first. HyperFrames warns when free memory is low. |
| You can't find the video | Ask Claude: "open the finished video". |

- **Update:** run `git pull`, then `bash install.sh` again.
- **Install only some styles:** `bash install.sh museum-poster-reel paper-cutout-explainer`
- **List the styles:** `bash install.sh --list`

<sub>**Credits:** the styles, artwork, sounds and music come from [reels-edit](https://github.com/ryansimmpson/reels-edit) under MIT licence.</sub>

## Extras

Some styles can create new pictures or fetch GIFs with your own `GEMINI_API_KEY`, `OPENAI_API_KEY` or `GIPHY_API_KEY`. None of these are needed for the examples above. Never commit a key to a repo.

Fonts and adapted code keep their own licences, stored inside each skill. Product logos belong to their owners. Only use footage, music and clips you have the right to use.
