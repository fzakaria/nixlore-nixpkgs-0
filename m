From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fix build with newer nodejs versions by bumping yauzl
Date: Sun, 28 Jun 2026 22:16:38 +0000
Message-ID: <536292.c4827565434@nixpkgs.nixlore.dev>
In-Reply-To: <536292@nixpkgs.nixlore.dev>
References: <536292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536292#issuecomment-4827565434
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#536292](https://github.com/NixOS/nixpkgs/pull/536292)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536292`
Commit: [`6308382b893ab84c7736904420b19c00802698cc`](https://github.com/NixOS/nixpkgs/commit/6308382b893ab84c7736904420b19c00802698cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6308382b893ab84c7736904420b19c00802698cc..pull/536292/head))
Merge: [`6a5b07b819d704caff511b0b7388e50b25a71227`](https://github.com/NixOS/nixpkgs/commit/6a5b07b819d704caff511b0b7388e50b25a71227)

Logs: https://github.com/TomaSajt/nixpkgs-review-gha/actions/runs/28335671601/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- logseq

  :white_check_mark: 10 packages built:

- cheating-daddy
- electron-fiddle
- mailspring
- ride
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- stoat-desktop
- ytmdesktop

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- logseq

  :white_check_mark: 10 packages built:

- cheating-daddy
- electron-fiddle
- mailspring
- ride
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- stoat-desktop
- ytmdesktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- logseq

  :x: 2 packages failed to build:

- stoat-desktop
- ytmdesktop

  :white_check_mark: 4 packages built:

- mailspring
- ride
- rstudio
- rstudioWrapper
