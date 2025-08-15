From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huenicorn: init at 1.0.11
Date: Fri, 15 Aug 2025 01:02:47 +0000
Message-ID: <432136.c3190319465@nixpkgs.nixlore.dev>
In-Reply-To: <432136@nixpkgs.nixlore.dev>
References: <432136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432136#issuecomment-3190319465
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432136`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16980281243

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-432136-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zyaq53jilf4jpsrmx1pfdkw68q0h3zlj-huenicorn-1.0.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-432136-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/373ydfi1qw9bivlzw3jcwkdbi1my7n7m-huenicorn-1.0.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- huenicorn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- huenicorn

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
