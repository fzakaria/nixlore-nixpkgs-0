From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] tor: 0.4.9.12 -> 0.4.9.13
Date: Thu, 24 Sep 2026 08:13:18 +0000
Message-ID: <566401.c5810416508@nixpkgs.nixlore.dev>
In-Reply-To: <566401@nixpkgs.nixlore.dev>
References: <566401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566401#issuecomment-5810416508
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 566401`
Commit: [`7f90708ea40799ca1b0f84b911aa521377774728`](https://github.com/NixOS/nixpkgs/commit/7f90708ea40799ca1b0f84b911aa521377774728) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f90708ea40799ca1b0f84b911aa521377774728..pull/566401/head))
Merge: [`e92b5b4dc2ddb317bcbcf4ecd95168aae44b54a0`](https://github.com/NixOS/nixpkgs/commit/e92b5b4dc2ddb317bcbcf4ecd95168aae44b54a0)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/35971669114/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- briar-desktop
- carburetor
- bisq2
- feather
- cwtch-ui
- sparrow
- tor
- tractor
- trezor-suite
- onionshare
- wahay
- onionshare-gui

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- bisq2
- feather
- carburetor
- sparrow
- tor
- tractor
- onionshare
- wahay
- trezor-suite
- onionshare-gui

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- onionshare
- tor

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- onionshare
- tor
