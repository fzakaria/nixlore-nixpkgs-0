From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-keepassxc: 0.14.3 -> 0.14.4
Date: Tue, 20 Oct 2026 09:11:59 +0000
Message-ID: <573966.c6287565242@nixpkgs.nixlore.dev>
In-Reply-To: <573966@nixpkgs.nixlore.dev>
References: <573966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573966#issuecomment-6287565242
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573966`
Commit: [`72636bc06e0f96e90cfaeccec164910654e3608f`](https://github.com/NixOS/nixpkgs/commit/72636bc06e0f96e90cfaeccec164910654e3608f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72636bc06e0f96e90cfaeccec164910654e3608f..pull/573966/head))
Merge: [`444be10f31f8b5d27ad7ec5162f86e7d756d979f`](https://github.com/NixOS/nixpkgs/commit/444be10f31f8b5d27ad7ec5162f86e7d756d979f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39396864655/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q7vbhn3ygidnz7qjkjswa673512510bh-git-credential-keepassxc-0.14.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4zxxdzc90g7zc6b3n7vfy8c0zfaq8i1-git-credential-keepassxc-0.14.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1vmsxl1d5z9pzzh32yhdf8s2a0iwyxvj-git-credential-keepassxc-0.14.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-credential-keepassxc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-credential-keepassxc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- git-credential-keepassxc
