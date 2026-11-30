From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icm: 0.11.5 -> 0.11.6
Date: Mon, 30 Nov 2026 04:34:53 +0000
Message-ID: <595361.c7268900968@nixpkgs.nixlore.dev>
In-Reply-To: <595361@nixpkgs.nixlore.dev>
References: <595361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595361#issuecomment-7268900968
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595361`
Commit: [`79c94d0d269d91a688acb92afd437dd8d4a8214f`](https://github.com/NixOS/nixpkgs/commit/79c94d0d269d91a688acb92afd437dd8d4a8214f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79c94d0d269d91a688acb92afd437dd8d4a8214f..pull/595361/head))
Merge: [`f31a02c4d7bc439ff95f600b1511dedea91ab0a8`](https://github.com/NixOS/nixpkgs/commit/f31a02c4d7bc439ff95f600b1511dedea91ab0a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46352871780/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xqnqbwzybmx4wpwhn1fx4c6c235986qd-icm-0.11.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3afbbcf69zq4b69k475a4hhs76l1f9a4-icm-0.11.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- icm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- icm
