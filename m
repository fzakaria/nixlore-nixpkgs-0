From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.srt: migrate to pyproject
Date: Sun, 09 Aug 2026 16:47:47 +0000
Message-ID: <549910.c5232625592@nixpkgs.nixlore.dev>
In-Reply-To: <549910@nixpkgs.nixlore.dev>
References: <549910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549910#issuecomment-5232625592
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 549910`
Commit: [`cd304afb3e0373be5f7af96c1c0fb5b9302fffec`](https://github.com/NixOS/nixpkgs/commit/cd304afb3e0373be5f7af96c1c0fb5b9302fffec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd304afb3e0373be5f7af96c1c0fb5b9302fffec..pull/549910/head))
Merge: [`5f3954bf34316532da21111957d9e4da54e928a1`](https://github.com/NixOS/nixpkgs/commit/5f3954bf34316532da21111957d9e4da54e928a1)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/31323006296/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- manim-slides

  :white_check_mark: 13 packages built:

- ffsubsync
- flexget
- git-sim
- manim
- mpvScripts.autosub
- mpvScripts.autosubsync-mpv
- python313Packages.manim
- python313Packages.srt
- python313Packages.subliminal
- python314Packages.manim
- python314Packages.srt
- python314Packages.subliminal
- tests.config-nix-unit

---
### `aarch64-linux`

  :x: 1 package failed to build:

- manim-slides

  :white_check_mark: 13 packages built:

- ffsubsync
- flexget
- git-sim
- manim
- mpvScripts.autosub
- mpvScripts.autosubsync-mpv
- python313Packages.manim
- python313Packages.srt
- python313Packages.subliminal
- python314Packages.manim
- python314Packages.srt
- python314Packages.subliminal
- tests.config-nix-unit

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- git-sim
- manim-slides

  :white_check_mark: 12 packages built:

- ffsubsync
- flexget
- manim
- mpvScripts.autosub
- mpvScripts.autosubsync-mpv
- python313Packages.manim
- python313Packages.srt
- python313Packages.subliminal
- python314Packages.manim
- python314Packages.srt
- python314Packages.subliminal
- tests.config-nix-unit
