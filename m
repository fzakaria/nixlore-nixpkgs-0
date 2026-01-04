From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] routedns: 0.1.51 -> 0.1.128
Date: Sun, 04 Jan 2026 17:11:34 +0000
Message-ID: <474893.c3708259429@nixpkgs.nixlore.dev>
In-Reply-To: <474893@nixpkgs.nixlore.dev>
References: <474893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474893#issuecomment-3708259429
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474893`
Commit: [`4e8206076bfdc808fe6b689cd141f7a207cec26f`](https://github.com/NixOS/nixpkgs/commit/4e8206076bfdc808fe6b689cd141f7a207cec26f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e8206076bfdc808fe6b689cd141f7a207cec26f..pull/474893/head))
Merge: [`fd3c77f112254391ae68006ede5ef17471894ae5`](https://github.com/NixOS/nixpkgs/commit/fd3c77f112254391ae68006ede5ef17471894ae5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20696129799

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474893-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/103wws8jf83rs7f7x67p4f1jvfs5h4m4-routedns-0.1.128
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474893-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2mpp80m6hjxyjmjkhc1rpi337q9n99yz-routedns-0.1.128
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474893-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5hmjdqxbzfib6g8v2s1ycrijznhrls63-routedns-0.1.128
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474893-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3s22qq475zd9jdp81xlkclp4h1sm5cbl-routedns-0.1.128
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- routedns

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- routedns

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- routedns

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- routedns
