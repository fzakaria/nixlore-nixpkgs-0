From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frei0r & gavl: gate gavl to linux & add the cmake flag to disable
Date: Wed, 05 Aug 2026 11:29:45 +0000
Message-ID: <549406.c5191161765@nixpkgs.nixlore.dev>
In-Reply-To: <549406@nixpkgs.nixlore.dev>
References: <549406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549406#issuecomment-5191161765
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 549406`
Commit: [`bb5552f6f4627efcd97e127411f14b658e42c29f`](https://github.com/NixOS/nixpkgs/commit/bb5552f6f4627efcd97e127411f14b658e42c29f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb5552f6f4627efcd97e127411f14b658e42c29f..pull/549406/head))
Merge: [`8fae0b5311a9fe689a49d505fa925b94492a710d`](https://github.com/NixOS/nixpkgs/commit/8fae0b5311a9fe689a49d505fa925b94492a710d)

Logs: https://github.com/nick-linux8/nixpkgs-review-gha/actions/runs/30982244914/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- manim-slides
- python313Packages.gdsfactory

  :white_check_mark: 59 packages built:

- audiobookshelf
- auto-editor
- displaycal
- escrotum
- ffcast
- ffmpeg-full (ffmpeg_8-full)
- ffmpeg_4-full
- ffmpeg_6-full
- ffmpeg_7-full
- flowblade
- frei0r
- giph
- git-sim
- handbrake
- hikounomizu
- imagination
- immich
- jellyfin
- jellyfin-ffmpeg
- kdePackages.kamoso
- kdePackages.kdenlive
- kdePackages.mlt (qt6Packages.mlt)
- krita
- krita-plugin-gmic
- krita-unwrapped
- liquidsoap
- manim
- midivisualizer
- mlt
- ocamlPackages.frei0r
- ocamlPackages_latest.frei0r
- peek
- printrun
- python313Packages.manim
- python313Packages.manimgl
- python313Packages.mlt
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.pyrender
- python313Packages.pytmx
- python313Packages.vmas
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.mlt
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pyrender
- python314Packages.pytmx
- restream
- rofi-screenshot
- shotcut
- stremio-service
- synfigstudio
- szurubooru.server
- tdarr
- tdarr-node
- tdarr-server
- tone
- wlr-layout-ui

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- manim-slides
- python313Packages.gdsfactory

  :white_check_mark: 59 packages built:

- audiobookshelf
- auto-editor
- displaycal
- escrotum
- ffcast
- ffmpeg-full (ffmpeg_8-full)
- ffmpeg_4-full
- ffmpeg_6-full
- ffmpeg_7-full
- flowblade
- frei0r
- giph
- git-sim
- handbrake
- hikounomizu
- imagination
- immich
- jellyfin
- jellyfin-ffmpeg
- kdePackages.kamoso
- kdePackages.kdenlive
- kdePackages.mlt (qt6Packages.mlt)
- krita
- krita-plugin-gmic
- krita-unwrapped
- liquidsoap
- manim
- midivisualizer
- mlt
- ocamlPackages.frei0r
- ocamlPackages_latest.frei0r
- peek
- printrun
- python313Packages.manim
- python313Packages.manimgl
- python313Packages.mlt
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.pyrender
- python313Packages.pytmx
- python313Packages.vmas
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.mlt
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pyrender
- python314Packages.pytmx
- restream
- rofi-screenshot
- shotcut
- stremio-service
- synfigstudio
- szurubooru.server
- tdarr
- tdarr-node
- tdarr-server
- tone
- wlr-layout-ui

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- git-sim
- hikounomizu
- manim-slides
- python313Packages.gdsfactory
- synfigstudio

  :white_check_mark: 33 packages built:

- auto-editor
- ffmpeg-full (ffmpeg_8-full)
- ffmpeg_4-full
- ffmpeg_6-full
- ffmpeg_7-full
- frei0r
- jellyfin
- jellyfin-ffmpeg
- kdePackages.mlt (qt6Packages.mlt)
- manim
- mlt
- ocamlPackages.frei0r
- ocamlPackages_latest.frei0r
- printrun
- python313Packages.manim
- python313Packages.manimgl
- python313Packages.mlt
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.pytmx
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.mlt
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pytmx
- restream
- stremio-service
- szurubooru.server
- tdarr
- tdarr-node
- tdarr-server
- tone
