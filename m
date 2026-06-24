From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: libaacs repair and convention update
Date: Wed, 24 Jun 2026 18:44:15 +0000
Message-ID: <531177.c4792551123@nixpkgs.nixlore.dev>
In-Reply-To: <531177@nixpkgs.nixlore.dev>
References: <531177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531177#issuecomment-4792551123
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 531177`
Commit: [`98cbdb32153f860fc2a9fc7f1c12734e19bcfe25`](https://github.com/NixOS/nixpkgs/commit/98cbdb32153f860fc2a9fc7f1c12734e19bcfe25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98cbdb32153f860fc2a9fc7f1c12734e19bcfe25..pull/531177/head))
Merge: [`be5f764515406902d44a719b56c18a9f8a0e7de4`](https://github.com/NixOS/nixpkgs/commit/be5f764515406902d44a719b56c18a9f8a0e7de4)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/28116240780/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- obs-studio-plugins.distroav

  :white_check_mark: 81 packages built:

- anilibria-winmaclinux
- arcan
- arcan-all-wrapped
- arcan-wrapped
- cantata
- castero
- cat9-wrapped
- ctune
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- kdePackages.elisa
- kdePackages.kasts
- kdePackages.phonon-vlc
- kphotoalbum
- libvlc
- libvlcpp
- megaglest
- mfaomp
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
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
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- pympress
- python313Packages.python-vlc
- python314Packages.python-vlc
- reaper
- vlc
- vlc-bittorrent
- xarcan

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- castero
- obs-studio-plugins.distroav

  :white_check_mark: 78 packages built:

- anilibria-winmaclinux
- arcan
- arcan-all-wrapped
- arcan-wrapped
- cantata
- cat9-wrapped
- ctune
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- kdePackages.elisa
- kdePackages.kasts
- kdePackages.phonon-vlc
- kphotoalbum
- libvlc
- libvlcpp
- megaglest
- mfaomp
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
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
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- pympress
- python313Packages.python-vlc
- python314Packages.python-vlc
- reaper
- vlc
- vlc-bittorrent
- xarcan
