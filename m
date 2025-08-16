From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sinkzone: init at 0.1.0
Date: Sat, 16 Aug 2025 06:51:13 +0000
Message-ID: <434155.c3193450779@nixpkgs.nixlore.dev>
In-Reply-To: <434155@nixpkgs.nixlore.dev>
References: <434155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434155#issuecomment-3193450779
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434155`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17005467766

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434155-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/122h4jsfzdvc4bsg5cg0lar1gbbm2vyh-sinkzone-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434155-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fgvycn7y8cn77z63ff5m05dib3581d6w-sinkzone-0.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434155-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p35znn8m8awm6464zzbq6l00yixjhsgb-sinkzone-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434155-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ww98738qca6cva8vbzh7imlzgl6wqfmw-sinkzone-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sinkzone

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sinkzone

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sinkzone

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sinkzone
