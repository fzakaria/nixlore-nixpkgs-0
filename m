From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siril: 1.4.4 -> 1.4.5
Date: Sat, 28 Nov 2026 23:58:00 +0000
Message-ID: <594767.c7247780716@nixpkgs.nixlore.dev>
In-Reply-To: <594767@nixpkgs.nixlore.dev>
References: <594767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594767#issuecomment-7247780716
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594767`
Commit: [`7017c88fd22f1047c1bfb7812f0b2d1759d5cef8`](https://github.com/NixOS/nixpkgs/commit/7017c88fd22f1047c1bfb7812f0b2d1759d5cef8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7017c88fd22f1047c1bfb7812f0b2d1759d5cef8..pull/594767/head))
Merge: [`289c2c3b58daadb401f37bc5339a01165994be52`](https://github.com/NixOS/nixpkgs/commit/289c2c3b58daadb401f37bc5339a01165994be52)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46203846042/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1xxv6cgk2nxq3fy5fxpjbs0jskjjbd3b-siril-1.4.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pdbxn3cm723z0dz5fx8vnkih2w9476q8-siril-1.4.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- siril

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- siril
