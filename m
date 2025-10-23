From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: 0.14.1 -> 0.14.2
Date: Thu, 23 Oct 2025 14:43:56 +0000
Message-ID: <454922.c3437418051@nixpkgs.nixlore.dev>
In-Reply-To: <454922@nixpkgs.nixlore.dev>
References: <454922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454922#issuecomment-3437418051
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454922`
Commit: [`970d375678cadebe84709567a8927afcdf176273`](https://github.com/NixOS/nixpkgs/commit/970d375678cadebe84709567a8927afcdf176273) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/970d375678cadebe84709567a8927afcdf176273..pull/454922/head))
Merge: [`7c724341d2b48b0be0c913685b47bb0c2eadf14e`](https://github.com/NixOS/nixpkgs/commit/7c724341d2b48b0be0c913685b47bb0c2eadf14e)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18751636085

---
### `x86_64-linux`

  :x: 59 packages failed to build:

- authenticator
- cobang
- daikhan
- dorion
- footage
- fractal
- gnome-contacts
- gnome-decoder
- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-listenbrainz
- mopidy-listenbrainz.dist
- mopidy-local
- mopidy-local.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- muzika
- pantheon.elementary-camera
- pantheon.elementary-videos
- recordbox
- showtime
- snapshot
- strawberry

---
### `aarch64-linux`

  :x: 59 packages failed to build:

- authenticator
- cobang
- daikhan
- dorion
- footage
- fractal
- gnome-contacts
- gnome-decoder
- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-listenbrainz
- mopidy-listenbrainz.dist
- mopidy-local
- mopidy-local.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- muzika
- pantheon.elementary-camera
- pantheon.elementary-videos
- recordbox
- showtime
- snapshot
- strawberry

---
### `x86_64-darwin` (sandbox = true)

  :x: 47 packages failed to build:

- footage
- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-listenbrainz
- mopidy-listenbrainz.dist
- mopidy-local
- mopidy-local.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- muzika
- showtime

---
### `aarch64-darwin` (sandbox = true)

  :x: 47 packages failed to build:

- footage
- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-listenbrainz
- mopidy-listenbrainz.dist
- mopidy-local
- mopidy-local.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist
- muzika
- showtime
