From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inputplumber: 0.81.0 -> 0.83.1
Date: Thu, 22 Oct 2026 05:56:54 +0000
Message-ID: <572597.c6333868305@nixpkgs.nixlore.dev>
In-Reply-To: <572597@nixpkgs.nixlore.dev>
References: <572597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572597#issuecomment-6333868305
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572597`
Commit: [`ec5c7d60d082d83875c5a314d1791b34d2655193`](https://github.com/NixOS/nixpkgs/commit/ec5c7d60d082d83875c5a314d1791b34d2655193) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec5c7d60d082d83875c5a314d1791b34d2655193..pull/572597/head))
Merge: [`643317283ca6d45d7cd0435bc028a1ad69c637f5`](https://github.com/NixOS/nixpkgs/commit/643317283ca6d45d7cd0435bc028a1ad69c637f5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39456208017/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0wkfwn256pw6mbdcvbghq0lh49gcwba0-inputplumber-0.82.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5j9xpzyhr0y3p898xshmwvhqhkydx77n-inputplumber-0.82.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inputplumber

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inputplumber

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
