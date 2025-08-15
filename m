From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] word-snatchers-cli: init at 4.3.0
Date: Fri, 15 Aug 2025 03:06:04 +0000
Message-ID: <433876.c3190477101@nixpkgs.nixlore.dev>
In-Reply-To: <433876@nixpkgs.nixlore.dev>
References: <433876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433876#issuecomment-3190477101
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433876`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16981811381

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433876-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fdsf3723nywwx2mwkrx5n7chixhfxpg8-word-snatchers-cli-4.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433876-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/48wx73rkm7gbzwf7962nk62wm7sv995n-word-snatchers-cli-4.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433876-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k0lbigg540qid4px3k6rvhs88bzbd20y-word-snatchers-cli-4.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433876-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/42vkr6wxivr8y53a560rc4y5qij714pr-word-snatchers-cli-4.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- word-snatchers-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- word-snatchers-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- word-snatchers-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- word-snatchers-cli
