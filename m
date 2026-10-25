From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpac-unstable: 26.07.0-unstable-2026-08-04 -> 26.07.0-unstable-2026-11-06
Date: Sun, 25 Oct 2026 15:41:36 +0000
Message-ID: <518151.c6399663992@nixpkgs.nixlore.dev>
In-Reply-To: <518151@nixpkgs.nixlore.dev>
References: <518151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518151#issuecomment-6399663992
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 518151`
Commit: [`0a13ef6edaed2be6d971351b6bfd0f8de399d96e`](https://github.com/NixOS/nixpkgs/commit/0a13ef6edaed2be6d971351b6bfd0f8de399d96e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a13ef6edaed2be6d971351b6bfd0f8de399d96e..pull/518151/head))
Merge: [`6d056eb76cc4c6b92fac91fe73a2c8bea1d10b6f`](https://github.com/NixOS/nixpkgs/commit/6d056eb76cc4c6b92fac91fe73a2c8bea1d10b6f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40207553407/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pcwihjw7ipid1m6sp89nflhr2qan7790-gpac-26.07.0-unstable-2026-10-12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/26gv4mva5ij00qr3sw1j8976zal803cz-gpac-26.07.0-unstable-2026-10-12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ylgc2hs4bz1yj20msq5j307yh49cxwyy-gpac-26.07.0-unstable-2026-10-12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gpac-unstable

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gpac-unstable

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gpac-unstable
