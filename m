From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mt32emu-smf2wav: 1.9.4 -> 1.9.5
Date: Thu, 26 Nov 2026 01:18:10 +0000
Message-ID: <593347.c7179637342@nixpkgs.nixlore.dev>
In-Reply-To: <593347@nixpkgs.nixlore.dev>
References: <593347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593347#issuecomment-7179637342
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593347`
Commit: [`03d8a2138451ec4540cbd45a28f1816f37718b52`](https://github.com/NixOS/nixpkgs/commit/03d8a2138451ec4540cbd45a28f1816f37718b52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03d8a2138451ec4540cbd45a28f1816f37718b52..pull/593347/head))
Merge: [`fb714c1fbe38844223f23366e6115dfb5569e45d`](https://github.com/NixOS/nixpkgs/commit/fb714c1fbe38844223f23366e6115dfb5569e45d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45734445120/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mk12n9cl9wmnafxnyyab09cp3ccckfbk-mt32emu-smf2wav-1.9.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqb6jc637qvw4fgi56hi0z0l104m5rw3-mt32emu-smf2wav-1.9.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hs6r711lyg6wpymafk4hzl921wjqgvir-mt32emu-smf2wav-1.9.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mt32emu-smf2wav

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mt32emu-smf2wav

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mt32emu-smf2wav
