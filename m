From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass: 2.61.1 -> 2.62
Date: Fri, 06 Nov 2026 02:44:12 +0000
Message-ID: <583441.c6675445522@nixpkgs.nixlore.dev>
In-Reply-To: <583441@nixpkgs.nixlore.dev>
References: <583441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583441#issuecomment-6675445522
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583441`
Commit: [`90e3142ae11bec4c5dfdf13dcbc7a8ff3b262d0e`](https://github.com/NixOS/nixpkgs/commit/90e3142ae11bec4c5dfdf13dcbc7a8ff3b262d0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90e3142ae11bec4c5dfdf13dcbc7a8ff3b262d0e..pull/583441/head))
Merge: [`b111450ca581bddb06d4ae935715b78306f3fee1`](https://github.com/NixOS/nixpkgs/commit/b111450ca581bddb06d4ae935715b78306f3fee1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42151696019/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/98dx8xzjdh2riva2vi5afsa1ahn7694d-keepass-2.62
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m6yl0vksypdxalrg157mj92lg32y087q-keepass-2.62
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sncmgdyv3lsx2pnalbivkkxdxd2jqxy7-keepass-2.62
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- keepass

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- keepass

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- keepass
