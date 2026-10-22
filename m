From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-proxy-virtwl: 0-unstable-2026-09-04 -> 0-unstable-2026-10-08
Date: Thu, 22 Oct 2026 05:24:50 +0000
Message-ID: <573151.c6333436513@nixpkgs.nixlore.dev>
In-Reply-To: <573151@nixpkgs.nixlore.dev>
References: <573151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573151#issuecomment-6333436513
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573151`
Commit: [`53005ea5a89da5a07f26b27055034003c621291f`](https://github.com/NixOS/nixpkgs/commit/53005ea5a89da5a07f26b27055034003c621291f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53005ea5a89da5a07f26b27055034003c621291f..pull/573151/head))
Merge: [`1b349d7f9e00ea51f1f2e83fccc7883bc2d61ef3`](https://github.com/NixOS/nixpkgs/commit/1b349d7f9e00ea51f1f2e83fccc7883bc2d61ef3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39437098430/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9c0h0pmsx4zvxj61jd6l66pp35r275wb-ocaml5.5.1-wayland-proxy-virtwl-0-unstable-2026-10-08
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hi7nabpsils7frdmm0cnagc659c9m63f-ocaml5.5.1-wayland-proxy-virtwl-0-unstable-2026-10-08
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wayland-proxy-virtwl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wayland-proxy-virtwl

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
