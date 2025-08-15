From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo-manager: init at 0.1.1
Date: Fri, 15 Aug 2025 09:48:23 +0000
Message-ID: <433895.c3191123127@nixpkgs.nixlore.dev>
In-Reply-To: <433895@nixpkgs.nixlore.dev>
References: <433895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433895#issuecomment-3191123127
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433895`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16987354645

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433895-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/krxvdka6nzp4a9kz66hzqf801qvw7pbf-e-imzo-manager-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433895-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/05il9psdsrrhvpd11ls7861ryfra709s-e-imzo-manager-0.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- e-imzo-manager

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- e-imzo-manager

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
