From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splash-cli: init at 0.9.5
Date: Sat, 16 Aug 2025 10:23:58 +0000
Message-ID: <434192.c3193566875@nixpkgs.nixlore.dev>
In-Reply-To: <434192@nixpkgs.nixlore.dev>
References: <434192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434192#issuecomment-3193566875
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434192`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17007277712

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434192-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pvjp4ffx26qmd5hc6kxqcyaf8k4k0gxj-splash-cli-0.6.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434192-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qndhnqsl2i4rsl0ibsd5m3jafjw2h7zb-splash-cli-0.6.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434192-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xqafrnz8xjzn938mmv1k6z182jxyi9nd-splash-cli-0.6.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434192-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n02glazr0spd2vnh2g1i9hxdijyrdcqi-splash-cli-0.6.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- splash-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- splash-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- splash-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- splash-cli
