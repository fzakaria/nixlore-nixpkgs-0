From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-desktopeditors: 9.4.0 -> 10.0.0
Date: Tue, 20 Oct 2026 02:27:47 +0000
Message-ID: <575151.c6281911404@nixpkgs.nixlore.dev>
In-Reply-To: <575151@nixpkgs.nixlore.dev>
References: <575151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575151#issuecomment-6281911404
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575151`
Commit: [`30d833235731c35a9872fd81b8d3df6cfa0847d6`](https://github.com/NixOS/nixpkgs/commit/30d833235731c35a9872fd81b8d3df6cfa0847d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30d833235731c35a9872fd81b8d3df6cfa0847d6..pull/575151/head))
Merge: [`b5a3ab588f6941fd962a477299bdcbda17ab79a2`](https://github.com/NixOS/nixpkgs/commit/b5a3ab588f6941fd962a477299bdcbda17ab79a2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39358556509/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fmsxfn64z19dw6jpglw6kdjzsjflk6xk-onlyoffice-desktopeditors-10.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- onlyoffice-desktopeditors

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
