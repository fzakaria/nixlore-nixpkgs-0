From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Sat, 07 Nov 2026 10:57:27 +0000
Message-ID: <551532.c6705913456@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-6705913456
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 551532`
Commit: [`a9f6e0d922819f80a0d56e3c07dabf0f1c14f427`](https://github.com/NixOS/nixpkgs/commit/a9f6e0d922819f80a0d56e3c07dabf0f1c14f427) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9f6e0d922819f80a0d56e3c07dabf0f1c14f427..pull/551532/head))
Merge: [`33b34060851be7505f9b8ec055ae033afad69512`](https://github.com/NixOS/nixpkgs/commit/33b34060851be7505f9b8ec055ae033afad69512)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/42364874388/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 6 packages built:

- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon
- proton-vpn-cli
- proton-vpn

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 6 packages built:

- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon
- proton-vpn-cli
- proton-vpn

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- proton-vpn
