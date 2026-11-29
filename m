From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.tibber_local: 2026.11.1 -> 2026.11.3
Date: Sun, 29 Nov 2026 23:53:08 +0000
Message-ID: <595174.c7264799766@nixpkgs.nixlore.dev>
In-Reply-To: <595174@nixpkgs.nixlore.dev>
References: <595174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595174#issuecomment-7264799766
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595174`
Commit: [`48f29b4f3f3ceb419749f562d52def1ec040ac90`](https://github.com/NixOS/nixpkgs/commit/48f29b4f3f3ceb419749f562d52def1ec040ac90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48f29b4f3f3ceb419749f562d52def1ec040ac90..pull/595174/head))
Merge: [`6724d81dd8c2e82003184d1be9ad7d5ecc941a20`](https://github.com/NixOS/nixpkgs/commit/6724d81dd8c2e82003184d1be9ad7d5ecc941a20)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46325548996/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x9laz967kkslah0ns9402rkv60pgcksn-python3.14-marq24-tibber_local-2026.11.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q73i8g4g3abwc0f47jvnflgfp1jjk0n3-python3.14-marq24-tibber_local-2026.11.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.tibber_local

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.tibber_local
