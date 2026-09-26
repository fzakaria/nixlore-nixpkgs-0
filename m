From: "vidhanio" <vidhanio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: 0.10.1 -> 0.11.2
Date: Sat, 26 Sep 2026 22:11:37 +0000
Message-ID: <566927.c5850347932@nixpkgs.nixlore.dev>
In-Reply-To: <566927@nixpkgs.nixlore.dev>
References: <566927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566927#issuecomment-5850347932
X-GitHub-Login: vidhanio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#566927](https://github.com/NixOS/nixpkgs/pull/566927)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 566927`
Commit: [`a760186c1d7369ee84b56d726f061ee289780fb7`](https://github.com/NixOS/nixpkgs/commit/a760186c1d7369ee84b56d726f061ee289780fb7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a760186c1d7369ee84b56d726f061ee289780fb7..pull/566927/head))
Merge: [`c226c67280a4560c51e9fe2d2e7c3913920bf691`](https://github.com/NixOS/nixpkgs/commit/c226c67280a4560c51e9fe2d2e7c3913920bf691)

Logs: https://github.com/vidhanio/nixpkgs-review-gha/actions/runs/36272317023/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vidhanio.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vidhanio.cachix.org-1:Qzk2G10fmck+K+pxP5nvHC5yl/ic315by091/bJpnio=
  ' \
  /nix/store/0mswdjg7dv7q0sv0bwjiy0qyyrh2i2rd-spotifast-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vidhanio.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vidhanio.cachix.org-1:Qzk2G10fmck+K+pxP5nvHC5yl/ic315by091/bJpnio=
  ' \
  /nix/store/fjhdxzk0ws5zwb21qmbs85ph8w43zhhk-spotifast-0.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vidhanio.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vidhanio.cachix.org-1:Qzk2G10fmck+K+pxP5nvHC5yl/ic315by091/bJpnio=
  ' \
  /nix/store/fnclwy2za5vyccyw4rv2ml9gilb83bzy-spotifast-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spotifast

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spotifast

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- spotifast
