From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-digital-rain: init at 0-unstable-2025-05-06
Date: Tue, 20 Oct 2026 01:00:07 +0000
Message-ID: <444452.c6280826262@nixpkgs.nixlore.dev>
In-Reply-To: <444452@nixpkgs.nixlore.dev>
References: <444452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444452#issuecomment-6280826262
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 444452`
Commit: [`25104e0197cd74ec822262273a7a4f7509f7cacd`](https://github.com/NixOS/nixpkgs/commit/25104e0197cd74ec822262273a7a4f7509f7cacd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/25104e0197cd74ec822262273a7a4f7509f7cacd..pull/444452/head))
Merge: [`037742d6e5c5f84c199f329a511a35f06335bfa5`](https://github.com/NixOS/nixpkgs/commit/037742d6e5c5f84c199f329a511a35f06335bfa5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39350080673/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ijjhnz1yjp0si26cnk42kky9azj8ccz7-matrix-0-unstable-2025-05-06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/skcpmnl0kaxnm44z4y6hrs2vcsz3zlpd-matrix-0-unstable-2025-05-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gqj3124z2cjygvvpj2467fvl7cjq6vpq-matrix-0-unstable-2025-05-06
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- matrix-digital-rain

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- matrix-digital-rain

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- matrix-digital-rain
