From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owntone: 29.3 -> 29.4
Date: Fri, 27 Nov 2026 11:52:11 +0000
Message-ID: <594060.c7217569113@nixpkgs.nixlore.dev>
In-Reply-To: <594060@nixpkgs.nixlore.dev>
References: <594060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594060#issuecomment-7217569113
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594060`
Commit: [`71f509a00618763c238daf28a6edd2df668e312d`](https://github.com/NixOS/nixpkgs/commit/71f509a00618763c238daf28a6edd2df668e312d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71f509a00618763c238daf28a6edd2df668e312d..pull/594060/head))
Merge: [`831ed990c51cdd9fe2612f8dc6c8077e3d319556`](https://github.com/NixOS/nixpkgs/commit/831ed990c51cdd9fe2612f8dc6c8077e3d319556)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45993562041/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z7ahq4c50cvpldwsnhk08bkwaymz391g-owntone-29.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4w28ppwmwjj74ax3cfhmr2846bvxv9ck-owntone-29.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- owntone

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- owntone
