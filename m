From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termirs: init at 0.2.0
Date: Sun, 23 Nov 2025 00:55:08 +0000
Message-ID: <453751.c3567253651@nixpkgs.nixlore.dev>
In-Reply-To: <453751@nixpkgs.nixlore.dev>
References: <453751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453751#issuecomment-3567253651
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453751`
Commit: [`f012a21caf3a41271b944953bc43b5156f0bc677`](https://github.com/NixOS/nixpkgs/commit/f012a21caf3a41271b944953bc43b5156f0bc677) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f012a21caf3a41271b944953bc43b5156f0bc677..pull/453751/head))
Merge: [`ac85e1922d368b066bee9a5e3478bb5abd3c6d33`](https://github.com/NixOS/nixpkgs/commit/ac85e1922d368b066bee9a5e3478bb5abd3c6d33)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19603248675

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453751-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3h8ys5fqx6565a3x63s3zijg0isgw8di-termirs-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453751-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4r1j1qwdnwa5nn5gancl977pa1q27m3m-termirs-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- termirs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- termirs

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- termirs

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- termirs

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453751`
Commit: [`f012a21caf3a41271b944953bc43b5156f0bc677`](https://github.com/NixOS/nixpkgs/commit/f012a21caf3a41271b944953bc43b5156f0bc677) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f012a21caf3a41271b944953bc43b5156f0bc677..pull/453751/head))
Merge: [`ac85e1922d368b066bee9a5e3478bb5abd3c6d33`](https://github.com/NixOS/nixpkgs/commit/ac85e1922d368b066bee9a5e3478bb5abd3c6d33)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19603248675

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453751-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3h8ys5fqx6565a3x63s3zijg0isgw8di-termirs-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453751-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4r1j1qwdnwa5nn5gancl977pa1q27m3m-termirs-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- termirs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- termirs

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- termirs

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- termirs
