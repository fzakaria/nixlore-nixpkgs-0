From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.soco: 0.30.11 -> 0.30.12
Date: Tue, 23 Sep 2025 12:09:50 +0000
Message-ID: <445519.c3323737464@nixpkgs.nixlore.dev>
In-Reply-To: <445519@nixpkgs.nixlore.dev>
References: <445519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445519#issuecomment-3323737464
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445519`
Commit: `0366b9694a9520a8bbbea2fbb8adab3c5ae0f00e`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- mkchromecast
- mkchromecast.dist

  :x: 4 packages failed to build:

- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)

  :white_check_mark: 26 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- home-assistant-component-tests.sonos
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.soco
- python312Packages.soco.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.soco
- python313Packages.soco.dist
- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc
- soco-cli
- soco-cli.dist
- supergee

---

Error logs: `x86_64-linux`

beets-unstable
<pre>play								play
playlist							playlist
plexupdate							plexupdate
random								random
replace							      <
replaygain							replaygain
rewrite								rewrite
scrub								scrub
smartplaylist							smartplaylist
sonosupdate							sonosupdate
spotify								spotify
subsonicplaylist						subsonicplaylist
subsonicupdate							subsonicupdate
substitute							substitute
the								the
thumbnails							thumbnails
types								types
unimported							unimported
web								web
zero								zero</pre>
