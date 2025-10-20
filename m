From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termirs: init at 0.2.0
Date: Mon, 20 Oct 2025 07:20:10 +0000
Message-ID: <453751.c3420883035@nixpkgs.nixlore.dev>
In-Reply-To: <453751@nixpkgs.nixlore.dev>
References: <453751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453751#issuecomment-3420883035
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453751`
Commit: [`7bfa4bd344f5c853117b9b2aa2966d4afea8d018`](https://github.com/NixOS/nixpkgs/commit/7bfa4bd344f5c853117b9b2aa2966d4afea8d018) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7bfa4bd344f5c853117b9b2aa2966d4afea8d018..pull/453751/head))
Merge: [`07c8366a4f4879ea3fc737860db69716aae6aef4`](https://github.com/NixOS/nixpkgs/commit/07c8366a4f4879ea3fc737860db69716aae6aef4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18644861193

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453751-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d4qbi0qhg62qkvzbg4yyi58cqv4dy7wi-termirs-0.1.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453751-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7q57ddr2mjjwni1hjg59k5yzyc40c6ya-termirs-0.1.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453751-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5jgdz711ccdmnh7c3vczzknnq6my902r-termirs-0.1.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453751-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zb7vmavnm5lpmzrg8788rzlkjjqpn20x-termirs-0.1.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- termirs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- termirs

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- termirs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- termirs
