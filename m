From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] poco: 1.15.3 -> 1.15.4
Date: Mon, 28 Sep 2026 21:48:28 +0000
Message-ID: <568003.c5879365936@nixpkgs.nixlore.dev>
In-Reply-To: <568003@nixpkgs.nixlore.dev>
References: <568003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568003#issuecomment-5879365936
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 568003`
Commit: [`55ca808a8945cd9a3a736dffb8d3460e5d496055`](https://github.com/NixOS/nixpkgs/commit/55ca808a8945cd9a3a736dffb8d3460e5d496055) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55ca808a8945cd9a3a736dffb8d3460e5d496055..pull/568003/head))
Merge: [`c54adb2b5dfc3d04a08c1cc98403285db6ad3ce3`](https://github.com/NixOS/nixpkgs/commit/c54adb2b5dfc3d04a08c1cc98403285db6ad3ce3)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/36481822695/attempts/1

---
### `x86_64-linux`
:white_check_mark: 12 packages built:

- collabora-desktop
- collabora-online
- craftos-pc
- mumble
- mumble_overlay
- murmur
- poco
- pothos
- projectm-sdl-cpp
- sanjuuni
- vscode-extensions.jackmacwindows.craftos-pc
- wahay

---
### `aarch64-linux`
:white_check_mark: 11 packages built:

- collabora-desktop
- collabora-online
- craftos-pc
- mumble
- murmur
- poco
- pothos
- projectm-sdl-cpp
- sanjuuni
- vscode-extensions.jackmacwindows.craftos-pc
- wahay

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- craftos-pc
- mumble
- poco
- vscode-extensions.jackmacwindows.craftos-pc

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- craftos-pc
- mumble
- poco
- vscode-extensions.jackmacwindows.craftos-pc
