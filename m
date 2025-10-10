From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frezze: init at 0.1.3
Date: Fri, 10 Oct 2025 00:33:07 +0000
Message-ID: <450501.c3387874247@nixpkgs.nixlore.dev>
In-Reply-To: <450501@nixpkgs.nixlore.dev>
References: <450501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450501#issuecomment-3387874247
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450501`
Commit: [`fda7ced8a0a12cfacce3f2b2a19e129956a65df5`](https://github.com/NixOS/nixpkgs/commit/fda7ced8a0a12cfacce3f2b2a19e129956a65df5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fda7ced8a0a12cfacce3f2b2a19e129956a65df5..pull/450501/head))
Merge: [`ddf51b8d8d07a977f240bca27df70d39d080c58f`](https://github.com/NixOS/nixpkgs/commit/ddf51b8d8d07a977f240bca27df70d39d080c58f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18392551889

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450501-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ahfgmrxxggyv9z43dnhfnz7jzi5icp2-frezze-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-450501-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/568nfyzd0064ilzqsk6wdcdsw0xf4gya-frezze-0.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-450501-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pgqsr2shwxi45w47s0j7llv4af2swxc7-frezze-0.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-450501-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w4vp6mx265ln6sfcf0gb9bl7amq78xfn-frezze-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- frezze

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- frezze

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- frezze

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- frezze
