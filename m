From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyscraper: 3.21.1 -> 3.21.2
Date: Fri, 27 Nov 2026 03:59:07 +0000
Message-ID: <593747.c7209425605@nixpkgs.nixlore.dev>
In-Reply-To: <593747@nixpkgs.nixlore.dev>
References: <593747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593747#issuecomment-7209425605
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593747`
Commit: [`f4f1b164cef3eeaf3e6f6e724423a01046cd818b`](https://github.com/NixOS/nixpkgs/commit/f4f1b164cef3eeaf3e6f6e724423a01046cd818b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4f1b164cef3eeaf3e6f6e724423a01046cd818b..pull/593747/head))
Merge: [`3125f138e00481ba799997799c804f744f380e9e`](https://github.com/NixOS/nixpkgs/commit/3125f138e00481ba799997799c804f744f380e9e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45936905240/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6xmxs3636mbc3p4d90nq3c3nvc1fizzy-skyscraper-3.21.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3pm3pfv996wcrbk4wx7ck9y1r6sypgyf-skyscraper-3.21.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- skyscraper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- skyscraper
