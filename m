From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lelwel: init at 0.10.0
Date: Mon, 18 Aug 2025 23:32:50 +0000
Message-ID: <434545.c3198717051@nixpkgs.nixlore.dev>
In-Reply-To: <434545@nixpkgs.nixlore.dev>
References: <434545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434545#issuecomment-3198717051
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434545`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17055022318

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434545-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhsci4cmsb3z0f2cbd4c93ydmjgxidm1-lelwel-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434545-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8d289yhddfza1yfac8ny7snc59k926rb-lelwel-0.9.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434545-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w0gg82gswaidkfyx18xhg7670fq71hv9-lelwel-0.9.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434545-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ybr73vca8n57gysnj3axyw7r59js437-lelwel-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lelwel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lelwel

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lelwel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lelwel
