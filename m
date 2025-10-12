From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 14:49:55 +0000
Message-ID: <451098.r3328776962@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#pullrequestreview-3328776962
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Besides the homepage, this looks alright.

I built everything on `x86_64-linux` (again after rebasing onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/0b4defa2584313f3b781240b29d61f6f9f7e0df3)).  Now `pingus` starts and I was able to play some levels without any issues.  Sound effects and background music sound lovely.  This is great!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `c3723d6b93967519dcd42c7fbeb4789ba5a2cd09`

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- argpp
- geomcpp
- logmich
- pingus
- priocpp
- sexp-cpp
- strutcpp
- tinycmmc
- tinygettext
- uitest
- wstsound
- xdgcpp
