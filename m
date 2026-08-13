From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Thu, 13 Aug 2026 20:28:25 +0000
Message-ID: <551532.c5286025455@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-5286025455
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 551532`
Commit: [`a09e1ba116de3c1b033ccbed8b4143c6aef593fa`](https://github.com/NixOS/nixpkgs/commit/a09e1ba116de3c1b033ccbed8b4143c6aef593fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a09e1ba116de3c1b033ccbed8b4143c6aef593fa..pull/551532/head))
Merge: [`34ba320a81ba7bd81d02a15b5928c4184dd5d83d`](https://github.com/NixOS/nixpkgs/commit/34ba320a81ba7bd81d02a15b5928c4184dd5d83d)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/31740680002/attempts/1

---
### `x86_64-linux`
:white_check_mark: 10 packages built:

- proton-vpn
- proton-vpn-cli
- python313Packages.proton-core
- python313Packages.proton-keyring-linux
- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon
- python314Packages.proton-core
- python314Packages.proton-keyring-linux
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon

---
### `aarch64-linux`
:white_check_mark: 10 packages built:

- proton-vpn
- proton-vpn-cli
- python313Packages.proton-core
- python313Packages.proton-keyring-linux
- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon
- python314Packages.proton-core
- python314Packages.proton-keyring-linux
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.proton-core
- python314Packages.proton-core
