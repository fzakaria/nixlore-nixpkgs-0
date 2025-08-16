From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termpicker: init at 1.5.2
Date: Sat, 16 Aug 2025 05:20:25 +0000
Message-ID: <434142.c3193402154@nixpkgs.nixlore.dev>
In-Reply-To: <434142@nixpkgs.nixlore.dev>
References: <434142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434142#issuecomment-3193402154
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434142`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17004683328

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434142-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rbnrc95gab7kwwnhk1v5v2rynd9fhdhn-termpicker-1.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434142-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3wy56w9wlmpbv3c0zcna9xq156a67llm-termpicker-1.4.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434142-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/87lpsdijz23xdfzfbwdg9njw7ky88fm8-termpicker-1.4.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434142-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qfh34yi86mzaq4h6al66bhdf9jg6mpy3-termpicker-1.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- termpicker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- termpicker

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- termpicker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- termpicker
