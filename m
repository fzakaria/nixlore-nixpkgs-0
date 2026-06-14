From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmytoes: init at 0.5.1
Date: Sun, 14 Jun 2026 06:03:59 +0000
Message-ID: <531241.c4700873109@nixpkgs.nixlore.dev>
In-Reply-To: <531241@nixpkgs.nixlore.dev>
References: <531241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531241#issuecomment-4700873109
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531241`
Commit: [`0aa54ed1134b5dcf51949b37ca45ddbbc230c970`](https://github.com/NixOS/nixpkgs/commit/0aa54ed1134b5dcf51949b37ca45ddbbc230c970) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0aa54ed1134b5dcf51949b37ca45ddbbc230c970..pull/531241/head))
Merge: [`77c313047edcf1651448b4865d09acd7fb999555`](https://github.com/NixOS/nixpkgs/commit/77c313047edcf1651448b4865d09acd7fb999555)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27490014283/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/gi7rczbzjhpbwk92a4dgnb6g6lvjzsns-allmytoes-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/2srhh979bfb6rjfg1acjxbq6bw6bz1vb-allmytoes-0.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mrfr0aa703r582bfrahc8982s3kcm29a-allmytoes-0.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- allmytoes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- allmytoes

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- allmytoes
