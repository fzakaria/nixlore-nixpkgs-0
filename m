From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freediameter: 1.6.0-unstable-2026-11-18 -> 1.6.0-unstable-2026-11-29
Date: Mon, 30 Nov 2026 04:28:11 +0000
Message-ID: <595343.c7268802666@nixpkgs.nixlore.dev>
In-Reply-To: <595343@nixpkgs.nixlore.dev>
References: <595343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595343#issuecomment-7268802666
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595343`
Commit: [`25122390ddd4484ff3bfe3f5727100a7eee48e37`](https://github.com/NixOS/nixpkgs/commit/25122390ddd4484ff3bfe3f5727100a7eee48e37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/25122390ddd4484ff3bfe3f5727100a7eee48e37..pull/595343/head))
Merge: [`eea321ba3b293c10a12acab50f232112008d1f41`](https://github.com/NixOS/nixpkgs/commit/eea321ba3b293c10a12acab50f232112008d1f41)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46353254525/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ml3zfjy08pm990g6gn77b2qnh7ldzxzv-freediameter-1.6.0-unstable-2026-11-29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pin1zp9539hhcghq59y601zim07pw737-freediameter-1.6.0-unstable-2026-11-29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freediameter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freediameter
