From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.auto-entities: 2.8.4 -> 2.9.0
Date: Mon, 30 Nov 2026 08:51:25 +0000
Message-ID: <595448.c7273429633@nixpkgs.nixlore.dev>
In-Reply-To: <595448@nixpkgs.nixlore.dev>
References: <595448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595448#issuecomment-7273429633
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595448`
Commit: [`6b702ee92e379cb8b43dd0b0094dee66d8d8e533`](https://github.com/NixOS/nixpkgs/commit/6b702ee92e379cb8b43dd0b0094dee66d8d8e533) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b702ee92e379cb8b43dd0b0094dee66d8d8e533..pull/595448/head))
Merge: [`30c34b48930fec5a9fdeb57912c889290ff92354`](https://github.com/NixOS/nixpkgs/commit/30c34b48930fec5a9fdeb57912c889290ff92354)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46384547378/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nl9190v8lbyvcbdj4vickcdj85zmlnzy-auto-entities-2.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x2j4855xn74l3cwxrzy64b3hx9m1cxnq-auto-entities-2.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/72yb7x7zbjnbc6va41vqyyf7d453yd1f-auto-entities-2.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.auto-entities

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.auto-entities

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.auto-entities
