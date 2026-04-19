From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm-gps-map: fix Darwin build by setting `CFLAGS=-std=gnu17`
Date: Sun, 19 Apr 2026 23:57:46 +0000
Message-ID: <511538.c4277115224@nixpkgs.nixlore.dev>
In-Reply-To: <511538@nixpkgs.nixlore.dev>
References: <511538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511538#issuecomment-4277115224
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511538`
Commit: `8c15d59750ca51ceec92ea7b60ddea0ca6ea6ae8`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- darktable
- gramps
- gramps.dist

  :white_check_mark: 3 packages built:

- osm-gps-map
- osm-gps-map.dev
- osm-gps-map.doc
