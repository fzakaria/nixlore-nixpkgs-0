From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freelens-bin: 2.0.0 -> 2.1.0
Date: Sun, 29 Nov 2026 09:55:39 +0000
Message-ID: <594954.c7254090483@nixpkgs.nixlore.dev>
In-Reply-To: <594954@nixpkgs.nixlore.dev>
References: <594954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594954#issuecomment-7254090483
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594954`
Commit: [`a1291e1eda26950436fe877f974b5c99ef7c4caa`](https://github.com/NixOS/nixpkgs/commit/a1291e1eda26950436fe877f974b5c99ef7c4caa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1291e1eda26950436fe877f974b5c99ef7c4caa..pull/594954/head))
Merge: [`ec3cfc6f18d73407d9d67e95103438e53684c7b7`](https://github.com/NixOS/nixpkgs/commit/ec3cfc6f18d73407d9d67e95103438e53684c7b7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46249157341/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qsphbwpxpxqi5m7gjm7l0979fm29fskp-freelens-bin-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rnm2v2k616pszl5sgqbkklsarba4hc3h-freelens-bin-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w3y2970m7zyrzmm036jwwaqi55can3lb-freelens-bin-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freelens-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freelens-bin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- freelens-bin
