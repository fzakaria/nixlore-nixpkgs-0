From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpu-x: modernize
Date: Thu, 20 Aug 2026 04:47:59 +0000
Message-ID: <554570.c5351491085@nixpkgs.nixlore.dev>
In-Reply-To: <554570@nixpkgs.nixlore.dev>
References: <554570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554570#issuecomment-5351491085
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 554570`
Commit: [`ac0aa4d02d791bfe8c026f94faa7de82cce4715f`](https://github.com/NixOS/nixpkgs/commit/ac0aa4d02d791bfe8c026f94faa7de82cce4715f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac0aa4d02d791bfe8c026f94faa7de82cce4715f..pull/554570/head))
Merge: [`e0457f77266ad1f46bc8f0868b4514c5d85d1061`](https://github.com/NixOS/nixpkgs/commit/e0457f77266ad1f46bc8f0868b4514c5d85d1061)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/32332471607/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/g6l21mzjwhvn4s9x8gzyha5yynn1qsd9-cpu-x-5.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cpu-x

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
