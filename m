From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisp: 1.6.1 -> 1.7.0
Date: Thu, 26 Nov 2026 01:21:29 +0000
Message-ID: <593307.c7179693610@nixpkgs.nixlore.dev>
In-Reply-To: <593307@nixpkgs.nixlore.dev>
References: <593307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593307#issuecomment-7179693610
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593307`
Commit: [`a5748109397bcc0a775531cabe0ad7632dfa3d88`](https://github.com/NixOS/nixpkgs/commit/a5748109397bcc0a775531cabe0ad7632dfa3d88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5748109397bcc0a775531cabe0ad7632dfa3d88..pull/593307/head))
Merge: [`faee2b5547419e80030bdacaa1546bd73720d9e1`](https://github.com/NixOS/nixpkgs/commit/faee2b5547419e80030bdacaa1546bd73720d9e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45734904457/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g1wr9kn1riqhz8ihi6zx61b62wyfc9mf-whisp-1.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vjrbkmbka8xpwmzj99pzdq9vzazl0l1y-whisp-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- whisp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- whisp
