From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tauon: 9.1.3 -> 10.0.1
Date: Tue, 26 May 2026 16:30:48 +0000
Message-ID: <521640.c4546227421@nixpkgs.nixlore.dev>
In-Reply-To: <521640@nixpkgs.nixlore.dev>
References: <521640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521640#issuecomment-4546227421
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lutris is already failing, and only rebuilding from the pypresence changes.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521640`
Commit: `a488e8e5b2cf7885e0a134a399c9667ef5faadaa`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- lutris
- lutris-free

  :white_check_mark: 10 packages built:

- high-tide
- jellyfin-mpv-shim
- lutris-unwrapped
- python313Packages.pypresence
- python314Packages.pypresence
- quodlibet-full
- quodlibet-xine-full
- rare
- skytemple
- tauon
