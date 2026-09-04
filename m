From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zennotes-desktop: 2.39.0 -> 2.45.0
Date: Fri, 04 Sep 2026 18:37:49 +0000
Message-ID: <559246.c5544945410@nixpkgs.nixlore.dev>
In-Reply-To: <559246@nixpkgs.nixlore.dev>
References: <559246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559246#issuecomment-5544945410
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#559246](https://github.com/NixOS/nixpkgs/pull/559246)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 559246`
Commit: [`0a6c833d7785626dcf1985653f7fb561a5c8e3cf`](https://github.com/NixOS/nixpkgs/commit/0a6c833d7785626dcf1985653f7fb561a5c8e3cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a6c833d7785626dcf1985653f7fb561a5c8e3cf..pull/559246/head))
Merge: [`93273195c6c03b2d1ff63a89304ffc4d1aacc915`](https://github.com/NixOS/nixpkgs/commit/93273195c6c03b2d1ff63a89304ffc4d1aacc915)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33962307566/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/2wclnlj1ql8v94bd6lifclg3yjn9682c-zennotes-desktop-2.45.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/spr31p0xq87zyqi05lvmqz0zj3pgalsn-zennotes-desktop-2.45.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/7z9v59l0y9al4ylkhxhz1dlz1fc9fsjy-zennotes-desktop-2.45.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zennotes-desktop
