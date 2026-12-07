From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] obs-studio-plugins: Modernise tree, add mistyttm to maintainers
Date: Mon, 07 Dec 2026 11:23:02 +0000
Message-ID: <598327.c7480453534@nixpkgs.nixlore.dev>
In-Reply-To: <598327@nixpkgs.nixlore.dev>
References: <598327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598327#issuecomment-7480453534
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598327 --tests`
Commit: [`f96d092b0f1b0b29384b3f70418d7e2ef8aea500`](https://github.com/NixOS/nixpkgs/commit/f96d092b0f1b0b29384b3f70418d7e2ef8aea500) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f96d092b0f1b0b29384b3f70418d7e2ef8aea500..pull/598327/head))
Merge: [`19fa720463c77f1484ccf2b76b9c621d5f61dfc1`](https://github.com/NixOS/nixpkgs/commit/19fa720463c77f1484ccf2b76b9c621d5f61dfc1)

Logs: https://github.com/Mistyttm/nixpkgs-review-gha/actions/runs/47806081210/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-browser-transition

  :x: 1 package failed to build:

- obs-studio-plugins.obs-input-overlay

  :white_check_mark: 48 packages built:

- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-stream-suite
- obs-studio-plugins.distroav
- obs-studio-plugins.obs-browser-transitions
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.droidcam-obs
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
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-vkcapture

---
### `aarch64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-browser-transition

  :x: 1 package failed to build:

- obs-studio-plugins.obs-input-overlay

  :white_check_mark: 46 packages built:

- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-stream-suite
- obs-studio-plugins.distroav
- obs-studio-plugins.obs-browser-transitions
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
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
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.wlrobs
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-teleport
