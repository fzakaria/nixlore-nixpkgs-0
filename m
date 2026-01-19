From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biwascheme: init at 0.8.3
Date: Mon, 19 Jan 2026 01:43:54 +0000
Message-ID: <481489.c3766051376@nixpkgs.nixlore.dev>
In-Reply-To: <481489@nixpkgs.nixlore.dev>
References: <481489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481489#issuecomment-3766051376
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481489`
Commit: [`28bd8b27a9d51c4bdf9b05edb37aff85e8e99dd4`](https://github.com/NixOS/nixpkgs/commit/28bd8b27a9d51c4bdf9b05edb37aff85e8e99dd4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28bd8b27a9d51c4bdf9b05edb37aff85e8e99dd4..pull/481489/head))
Merge: [`fc6e6887c38a4489e7fdb0a28f0167df7700e51c`](https://github.com/NixOS/nixpkgs/commit/fc6e6887c38a4489e7fdb0a28f0167df7700e51c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21122205513

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481489-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kvm5xw2vi0idq4z006ldrljwzndfcxrj-biwascheme-0.8.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481489-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j505j7cvadcqcn8780j5lxc1kqkm345p-biwascheme-0.8.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481489-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/igps5n92xaj20by2qni0fwqs7xqrhd3j-biwascheme-0.8.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481489-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gp0sxm07vggj31gl1n61i2qrmqg21x6g-biwascheme-0.8.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- biwascheme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- biwascheme

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- biwascheme

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- biwascheme
