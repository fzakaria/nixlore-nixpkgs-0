From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] gfxreconstruct: 1.0.4 -> 1.0.4-unstable-2025-10-30
Date: Sat, 03 Jan 2026 21:29:16 +0000
Message-ID: <476708.c3707369894@nixpkgs.nixlore.dev>
In-Reply-To: <476708@nixpkgs.nixlore.dev>
References: <476708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476708#issuecomment-3707369894
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476708`
Commit: [`fd463d8140661c9529422cf66de11f0c5d33cab5`](https://github.com/NixOS/nixpkgs/commit/fd463d8140661c9529422cf66de11f0c5d33cab5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd463d8140661c9529422cf66de11f0c5d33cab5..pull/476708/head))
Merge: [`cf2f245feaa04a045a24847ec7e61548d3626292`](https://github.com/NixOS/nixpkgs/commit/cf2f245feaa04a045a24847ec7e61548d3626292)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20683027286

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476708-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/av89nihvp6gayv07j6fb0wllipf91wv4-gfxreconstruct-1.0.4-unstable-2025-10-30
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476708-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5xqp59ffr2x688jfa45d2s58432fckrp-gfxreconstruct-1.0.4-unstable-2025-10-30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gfxreconstruct

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gfxreconstruct
