From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: build and bundle lrclib-solver
Date: Tue, 26 May 2026 16:34:13 +0000
Message-ID: <521432.c4546265504@nixpkgs.nixlore.dev>
In-Reply-To: <521432@nixpkgs.nixlore.dev>
References: <521432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521432#issuecomment-4546265504
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lutris failure is from already failing + pypresence update causing a rebuild

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521432`
Commit: `c952688dcedbaa6193a1db7a4446ba4592c4799d`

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
