From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.guessit: migrate to pyproject
Date: Fri, 31 Jul 2026 14:29:03 +0000
Message-ID: <547771.c5143971046@nixpkgs.nixlore.dev>
In-Reply-To: <547771@nixpkgs.nixlore.dev>
References: <547771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547771#issuecomment-5143971046
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 547771`
Commit: [`c90abd9bcba9131ea27ea726a34047ee42f50c06`](https://github.com/NixOS/nixpkgs/commit/c90abd9bcba9131ea27ea726a34047ee42f50c06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c90abd9bcba9131ea27ea726a34047ee42f50c06..pull/547771/head))
Merge: [`051b8db84fc16119945f479362deef742975f2bd`](https://github.com/NixOS/nixpkgs/commit/051b8db84fc16119945f479362deef742975f2bd)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/30637945350/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- upsies

  :white_check_mark: 8 packages built:

- flexget
- mnamer
- mpvScripts.autosub
- python313Packages.guessit
- python313Packages.subliminal
- python314Packages.guessit
- python314Packages.subliminal
- sabnzbd

---
### `aarch64-linux`

  :x: 1 package failed to build:

- upsies

  :white_check_mark: 8 packages built:

- flexget
- mnamer
- mpvScripts.autosub
- python313Packages.guessit
- python313Packages.subliminal
- python314Packages.guessit
- python314Packages.subliminal
- sabnzbd

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- flexget
- mpvScripts.autosub
- python313Packages.subliminal
- python314Packages.subliminal
- upsies

  :white_check_mark: 3 packages built:

- mnamer
- python313Packages.guessit
- python314Packages.guessit
