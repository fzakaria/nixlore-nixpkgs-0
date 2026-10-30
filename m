From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conky: 1.25.3 -> 1.25.5
Date: Fri, 30 Oct 2026 06:13:37 +0000
Message-ID: <579482.c6516304376@nixpkgs.nixlore.dev>
In-Reply-To: <579482@nixpkgs.nixlore.dev>
References: <579482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579482#issuecomment-6516304376
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579482`
Commit: [`01eabe95a23eadbe50270ae242a42d97df774c04`](https://github.com/NixOS/nixpkgs/commit/01eabe95a23eadbe50270ae242a42d97df774c04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01eabe95a23eadbe50270ae242a42d97df774c04..pull/579482/head))
Merge: [`2f0e3b629d9544cce8e7c65fbe0442b33d63bb83`](https://github.com/NixOS/nixpkgs/commit/2f0e3b629d9544cce8e7c65fbe0442b33d63bb83)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41012293103/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1n3hsf99v631q1ckzrm7rasw3h8mi6ax-conky-1.25.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fd21qbg2bcqbwa5fay38rxwr3ywb4947-conky-1.25.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- conky

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- conky
