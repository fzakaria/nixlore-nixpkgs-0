From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tracking: list of package sets
Date: Tue, 27 Jan 2026 17:09:26 +0000
Message-ID: <484418.c3806418255@nixpkgs.nixlore.dev>
In-Reply-To: <484418@nixpkgs.nixlore.dev>
References: <484418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484418#issuecomment-3806418255
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something's I noticed while looking over the list:
- `home-assistant-component-tests` got moved into `tests` #435000
- `ocamlPackages_latest` was recently added and is missing in the list #478532
- `xorg` due to be dropped #479553
- `nodePackages_latest` and `nodePackages` due to be dropped #229475
- `gnome2` due to be dropped #39976
- `python2Packages` and `python27Packages` due to be dropped #479927
- `pantheon`, `mate`, `lomiri`, `lxqt`,  `lumina` and `xfce` these can probably be moved to top-level similar to `cinnamon` and most of `gnome`
