From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: update ffmpeg in accordance with upstream
Date: Tue, 27 Oct 2026 15:18:01 +0000
Message-ID: <579228.c6445849380@nixpkgs.nixlore.dev>
In-Reply-To: <579228@nixpkgs.nixlore.dev>
References: <579228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579228#issuecomment-6445849380
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 579228`
Commit: [`44e6444698d3e7105eab6a875b3a4ca00f55cee5`](https://github.com/NixOS/nixpkgs/commit/44e6444698d3e7105eab6a875b3a4ca00f55cee5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44e6444698d3e7105eab6a875b3a4ca00f55cee5..pull/579228/head))
Merge: [`9c96621c9ed71e6b6f364262a7db172b8a58f37c`](https://github.com/NixOS/nixpkgs/commit/9c96621c9ed71e6b6f364262a7db172b8a58f37c)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40511262900/attempts/1

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- ideamaker
- castero
- kphotoalbum
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-source-switcher

  :white_check_mark: 75 packages built:

- arcan
- arcan-wrapped
- arcan-all-wrapped
- cat9-wrapped
- ctune
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- cantata
- kdePackages.kasts
- kdePackages.phonon-vlc
- libvlc
- kdePackages.elisa
- libvlcpp
- mfaomp
- obs-studio
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- megaglest
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- obs-studio-plugins.obs-websocket
- prio-wrapped
- pympress
- python314Packages.python-vlc
- python313Packages.python-vlc
- vlc
- vlc-bittorrent
- xarcan
- reaper
- obs-studio-plugins.obs-vkcapture

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- kphotoalbum
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- castero

  :white_check_mark: 73 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- cat9-wrapped
- ctune
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- cantata
- kdePackages.kasts
- kdePackages.phonon-vlc
- libvlc
- libvlcpp
- kdePackages.elisa
- mfaomp
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-aitum-multistream
- megaglest
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- pympress
- obs-studio-plugins.obs-vertical-canvas
- python314Packages.python-vlc
- python313Packages.python-vlc
- vlc
- xarcan
- reaper
- vlc-bittorrent
