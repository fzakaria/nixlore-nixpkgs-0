From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] dracut: add patch for CVE-2026-6893
Date: Sat, 25 Jul 2026 20:57:19 +0000
Message-ID: <545749.c5080548538@nixpkgs.nixlore.dev>
In-Reply-To: <545749@nixpkgs.nixlore.dev>
References: <545749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545749#issuecomment-5080548538
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545749`
Commit: [`767be395d51798d0af12bceeeaf159496cb5dffd`](https://github.com/NixOS/nixpkgs/commit/767be395d51798d0af12bceeeaf159496cb5dffd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/767be395d51798d0af12bceeeaf159496cb5dffd..pull/545749/head))
Merge: [`7f2d773d5e5edb381aa28bad222ba6ec193a3cdf`](https://github.com/NixOS/nixpkgs/commit/7f2d773d5e5edb381aa28bad222ba6ec193a3cdf)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/30174496734/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- blivet-gui
- dracut
- python313Packages.blivet
- python314Packages.blivet

---
### `aarch64-linux`
:x: 1 package failed to build:

- dracut

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
