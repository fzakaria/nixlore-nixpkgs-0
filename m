From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sointu: init at 0.4.1-unstable-2025-08-13
Date: Sat, 16 Aug 2025 06:57:17 +0000
Message-ID: <433507.c3193453369@nixpkgs.nixlore.dev>
In-Reply-To: <433507@nixpkgs.nixlore.dev>
References: <433507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433507#issuecomment-3193453369
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433507`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17005559673

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433507-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0vmdhcyfgal9wiys87ys7305d05xh6fv-sointu-0.4.1-unstable-2025-08-13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433507-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8p435fsiamwyrmf7pqim7cccg0769zs9-sointu-0.4.1-unstable-2025-08-13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sointu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sointu

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
