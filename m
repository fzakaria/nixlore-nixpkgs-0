From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.inky: init at 2.3.0
Date: Fri, 30 Jan 2026 21:56:30 +0000
Message-ID: <482926.c3825959387@nixpkgs.nixlore.dev>
In-Reply-To: <482926@nixpkgs.nixlore.dev>
References: <482926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482926#issuecomment-3825959387
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#482926](https://github.com/NixOS/nixpkgs/pull/482926)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482926`
Commit: [`d9e911c831dc5912a010dd5855b3ebd1ff626118`](https://github.com/NixOS/nixpkgs/commit/d9e911c831dc5912a010dd5855b3ebd1ff626118) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9e911c831dc5912a010dd5855b3ebd1ff626118..pull/482926/head))
Merge: [`c73b1c7ee8b7d0078d975974cf68def4b585363c`](https://github.com/NixOS/nixpkgs/commit/c73b1c7ee8b7d0078d975974cf68def4b585363c)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/21531541689

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.gpiodevice
- python313Packages.gpiodevice.dist
- python313Packages.inky
- python313Packages.inky.dist
- python314Packages.gpiodevice
- python314Packages.gpiodevice.dist
- python314Packages.inky
- python314Packages.inky.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.gpiodevice
- python313Packages.gpiodevice.dist
- python313Packages.inky
- python313Packages.inky.dist
- python314Packages.gpiodevice
- python314Packages.gpiodevice.dist
- python314Packages.inky
- python314Packages.inky.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*

dependency: [libgpiod](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/li/libgpiod/package.nix#L39) is linux only
