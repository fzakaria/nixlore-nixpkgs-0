From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalping-cli: 1.5.2 -> 1.6.0
Date: Fri, 25 Sep 2026 11:37:33 +0000
Message-ID: <566800.c5831745522@nixpkgs.nixlore.dev>
In-Reply-To: <566800@nixpkgs.nixlore.dev>
References: <566800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566800#issuecomment-5831745522
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 566800`
Commit: [`4f177598e7b62003d013e46c48f731402c95445b`](https://github.com/NixOS/nixpkgs/commit/4f177598e7b62003d013e46c48f731402c95445b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f177598e7b62003d013e46c48f731402c95445b..pull/566800/head))
Merge: [`36ea655116593345f869d587ba9fe926fca4c942`](https://github.com/NixOS/nixpkgs/commit/36ea655116593345f869d587ba9fe926fca4c942)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/36129971471/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/k8svlzs6f91sw5xm70yzmzi3qm68s626-globalping-cli-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/xbfkbx9qmai2gqga1kjza8jfy3dk1w58-globalping-cli-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/3c9z13czpb1wmzv1dkvk4ryasf0hw1jf-globalping-cli-1.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- globalping-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- globalping-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- globalping-cli
