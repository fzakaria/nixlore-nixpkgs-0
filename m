From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vertical-canvas: 1.6.5 -> 1.6.6
Date: Tue, 20 Oct 2026 03:49:07 +0000
Message-ID: <575031.c6282904532@nixpkgs.nixlore.dev>
In-Reply-To: <575031@nixpkgs.nixlore.dev>
References: <575031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575031#issuecomment-6282904532
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575031`
Commit: [`a0b4acd83cc999727943929657a73fb17f1ceac8`](https://github.com/NixOS/nixpkgs/commit/a0b4acd83cc999727943929657a73fb17f1ceac8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0b4acd83cc999727943929657a73fb17f1ceac8..pull/575031/head))
Merge: [`81534c633e05a606f036db877a1f59e3587d5b0e`](https://github.com/NixOS/nixpkgs/commit/81534c633e05a606f036db877a1f59e3587d5b0e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39365218076/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/haccagib2gzcs22j7zy7nnvyx2kh37vk-obs-vertical-canvas-1.6.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z9pf7bj9aws8m17i477ck3wsy2ryv71r-obs-vertical-canvas-1.6.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- obs-studio-plugins.obs-vertical-canvas

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- obs-studio-plugins.obs-vertical-canvas

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
