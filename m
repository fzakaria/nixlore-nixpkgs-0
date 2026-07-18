From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-rs: 0.14.4 -> 0.15.3
Date: Sat, 18 Jul 2026 22:25:06 +0000
Message-ID: <534714.c5013159702@nixpkgs.nixlore.dev>
In-Reply-To: <534714@nixpkgs.nixlore.dev>
References: <534714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534714#issuecomment-5013159702
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 534714`
Commit: [`27cb7bf2428ca03659bc72f9eb5b663e6ff8b77e`](https://github.com/NixOS/nixpkgs/commit/27cb7bf2428ca03659bc72f9eb5b663e6ff8b77e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27cb7bf2428ca03659bc72f9eb5b663e6ff8b77e..pull/534714/head))
Merge: [`cde5e17164e37db490d48f54574bc5f9069ac888`](https://github.com/NixOS/nixpkgs/commit/cde5e17164e37db490d48f54574bc5f9069ac888)

Logs: https://github.com/hesiod/nixpkgs-review-gha/actions/runs/29657285626/attempts/1

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-spotify (mopidyPackages.mopidy-spotify)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- recordbox

  :white_check_mark: 18 packages built:

- authenticator
- cobang
- daikhan
- dorion
- footage
- fractal
- gelly
- gnome-contacts
- gnome-decoder
- gst_all_1.gst-plugins-rs
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- pantheon.elementary-camera
- pantheon.elementary-videos
- showtime
- snapshot
- strawberry
- warp

---
### `aarch64-linux`

  :x: 20 packages failed to build:

- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-spotify (mopidyPackages.mopidy-spotify)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- recordbox

  :white_check_mark: 18 packages built:

- authenticator
- cobang
- daikhan
- dorion
- footage
- fractal
- gelly
- gnome-contacts
- gnome-decoder
- gst_all_1.gst-plugins-rs
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- pantheon.elementary-camera
- pantheon.elementary-videos
- showtime
- snapshot
- strawberry
- warp

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 23 packages failed to build:

- gst_all_1.gst-plugins-rs
- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-spotify (mopidyPackages.mopidy-spotify)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- showtime
