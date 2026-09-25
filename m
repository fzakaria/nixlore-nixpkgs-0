From: "vidhanio" <vidhanio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: rename from fastpotify; 0.7.1 -> 0.10.1
Date: Fri, 25 Sep 2026 02:06:51 +0000
Message-ID: <563375.c5825499882@nixpkgs.nixlore.dev>
In-Reply-To: <563375@nixpkgs.nixlore.dev>
References: <563375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563375#issuecomment-5825499882
X-GitHub-Login: vidhanio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#563375](https://github.com/NixOS/nixpkgs/pull/563375)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 563375`
Commit: [`1e1ea21ef0df80379086017cf344c93cd1fdcd8a`](https://github.com/NixOS/nixpkgs/commit/1e1ea21ef0df80379086017cf344c93cd1fdcd8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e1ea21ef0df80379086017cf344c93cd1fdcd8a..pull/563375/head))
Merge: [`84010691d8fafb5996bd452c613fbdb5bded4064`](https://github.com/NixOS/nixpkgs/commit/84010691d8fafb5996bd452c613fbdb5bded4064)

Logs: https://github.com/vidhanio/nixpkgs-review-gha/actions/runs/36085829701/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vidhanio.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vidhanio.cachix.org-1:Qzk2G10fmck+K+pxP5nvHC5yl/ic315by091/bJpnio=
  ' \
  /nix/store/cbfd04qmf9787jknrv43clhm1f9rfpjh-spotifast-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vidhanio.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vidhanio.cachix.org-1:Qzk2G10fmck+K+pxP5nvHC5yl/ic315by091/bJpnio=
  ' \
  /nix/store/gcikxr2048w23m06y8v79j7inqx8hsji-spotifast-0.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vidhanio.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vidhanio.cachix.org-1:Qzk2G10fmck+K+pxP5nvHC5yl/ic315by091/bJpnio=
  ' \
  /nix/store/gfn5f2ascr2hxalyf1hmq551vzc4vc6k-spotifast-0.10.1
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- fastpotify

  :white_check_mark: 1 package built:

- spotifast

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- fastpotify

  :white_check_mark: 1 package built:

- spotifast

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- fastpotify

  :white_check_mark: 1 package built:

- spotifast
