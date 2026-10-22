From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-language-platform: 2026-08-10 -> 2026-10-14
Date: Thu, 22 Oct 2026 05:54:08 +0000
Message-ID: <572742.c6333830537@nixpkgs.nixlore.dev>
In-Reply-To: <572742@nixpkgs.nixlore.dev>
References: <572742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572742#issuecomment-6333830537
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572742`
Commit: [`eced80849db255348bdb833685a706aec0b7a51e`](https://github.com/NixOS/nixpkgs/commit/eced80849db255348bdb833685a706aec0b7a51e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eced80849db255348bdb833685a706aec0b7a51e..pull/572742/head))
Merge: [`a546f013bb8bf85f94b23b47bda0748c8c5c09e8`](https://github.com/NixOS/nixpkgs/commit/a546f013bb8bf85f94b23b47bda0748c8c5c09e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39453372556/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zifi5llw43jlv9is5la0dny695azdqlp-erlang-language-platform-2026-10-05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2pgx6yrkzkma22h0h3214qgfpaq6skqw-erlang-language-platform-2026-10-05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xl19md05m2fv8lvfxm2jw580kblpqr2f-erlang-language-platform-2026-10-05
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- erlang-language-platform

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- erlang-language-platform

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- erlang-language-platform
