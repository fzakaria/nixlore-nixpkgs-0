From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtexprintf: 1.31 -> .1.31
Date: Fri, 20 Nov 2026 20:49:56 +0000
Message-ID: <590849.c7050292904@nixpkgs.nixlore.dev>
In-Reply-To: <590849@nixpkgs.nixlore.dev>
References: <590849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590849#issuecomment-7050292904
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590849`
Commit: [`224edd31880949488a9d42b80040a22b3ad54da2`](https://github.com/NixOS/nixpkgs/commit/224edd31880949488a9d42b80040a22b3ad54da2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/224edd31880949488a9d42b80040a22b3ad54da2..pull/590849/head))
Merge: [`06f4b12b04e5b881598b387e2498d976e037de9b`](https://github.com/NixOS/nixpkgs/commit/06f4b12b04e5b881598b387e2498d976e037de9b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44813270732/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mw059dqfz9215k960b5vr7ill2riq0s4-libtexprintf-.1.31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d0i7xhnd59v8kgh9431p4nyf3r7hvvli-libtexprintf-.1.31
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/carpr6gfkqqz0gzdqhxgh4jxvhhkwbad-libtexprintf-.1.31
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libtexprintf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libtexprintf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libtexprintf
