From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: fix riscv64-linux build
Date: Mon, 29 Jun 2026 18:28:41 +0000
Message-ID: <533657.c4835723857@nixpkgs.nixlore.dev>
In-Reply-To: <533657@nixpkgs.nixlore.dev>
References: <533657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533657#issuecomment-4835723857
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 533657`
Commit: [`99711f7b3172a18235642551e96ab2b9c935140f`](https://github.com/NixOS/nixpkgs/commit/99711f7b3172a18235642551e96ab2b9c935140f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99711f7b3172a18235642551e96ab2b9c935140f..pull/533657/head))
Merge: [`d14d7b0992f03fe29f5a0d2b977a053b71fdcdb1`](https://github.com/NixOS/nixpkgs/commit/d14d7b0992f03fe29f5a0d2b977a053b71fdcdb1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/28383806249/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- botamusique

  :x: 9 packages failed to build:

- castero
- cine
- hydrus
- jellyfin-mpv-shim
- klipperscreen
- minitube
- plex-mpv-shim
- python313Packages.mpv
- python314Packages.mpv

  :white_check_mark: 100 packages built:

- adl
- ani-cli
- auto-editor
- bilibili-tui
- bluebubbles
- catt
- celluloid
- clapper
- clapper-enhancers
- cliamp
- cplay-ng
- curseradio
- delfin
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- haruna
- hypnotix
- invidtui
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.kalarm
- kdePackages.plasmatube
- kikoplay
- kodiPackages.sendtokodi
- linux-wallpaperengine
- liquidsoap
- lollypop
- losange
- mealie
- memento
- mkchromecast
- monophony
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipeline
- previewqt
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.tubeup
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- python314Packages.yt-dlp-light
- qimgv
- qtgreet
- radiance-vj
- radio-cli
- radioboat
- scdl
- sharedown
- shira
- simple-live-app
- somafm-cli
- spotdl
- stremio-linux-shell
- subtitleedit
- svp
- switchfin
- szurubooru.server
- tartube-yt-dlp
- tests.home-assistant-components.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- video-downloader
- vrcvideocacher
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- botamusique

  :x: 3 packages failed to build:

- castero
- minitube
- python314Packages.mpv

  :white_check_mark: 103 packages built:

- adl
- ani-cli
- auto-editor
- bilibili-tui
- bluebubbles
- catt
- celluloid
- cine
- clapper
- clapper-enhancers
- cliamp
- cplay-ng
- curseradio
- delfin
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- haruna
- hydrus
- hypnotix
- invidtui
- jellyfin-mpv-shim
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.kalarm
- kdePackages.plasmatube
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- liquidsoap
- lollypop
- losange
- mealie
- memento
- mkchromecast
- monophony
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipeline
- plex-mpv-shim
- previewqt
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.mpv
- python313Packages.tubeup
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- python314Packages.yt-dlp-light
- qimgv
- qtgreet
- radiance-vj
- radio-cli
- radioboat
- scdl
- sharedown
- shira
- simple-live-app
- somafm-cli
- spotdl
- stremio-linux-shell
- subtitleedit
- switchfin
- szurubooru.server
- tartube-yt-dlp
- tests.home-assistant-components.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- video-downloader
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- botamusique

  :x: 9 packages failed to build:

- gpodder
- hydrus
- jellyfin-mpv-shim
- mealie
- previewqt
- python313Packages.mpv
- python314Packages.mpv
- switchfin
- video-downloader

  :white_check_mark: 57 packages built:

- ani-cli
- auto-editor
- bilibili-tui
- catt
- cliamp
- cplay-ng
- curseradio
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gonic
- gophertube
- gtk-pipe-viewer
- invidtui
- jellyfin-tui
- jellytui
- kodiPackages.sendtokodi
- mkchromecast
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- pinchflat
- pipe-viewer
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.tubeup
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- python314Packages.yt-dlp-light
- radio-cli
- radioboat
- scdl
- shira
- somafm-cli
- spotdl
- subtitleedit
- szurubooru.server
- tomato-c
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music
