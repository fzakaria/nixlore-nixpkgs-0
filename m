From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbm: 1.5.1 -> 1.5.2
Date: Tue, 20 Oct 2026 14:11:36 +0000
Message-ID: <573171.c6292875906@nixpkgs.nixlore.dev>
In-Reply-To: <573171@nixpkgs.nixlore.dev>
References: <573171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573171#issuecomment-6292875906
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573171`
Commit: [`9ff2dbdc195581e8065162353aadb1873f4744f5`](https://github.com/NixOS/nixpkgs/commit/9ff2dbdc195581e8065162353aadb1873f4744f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ff2dbdc195581e8065162353aadb1873f4744f5..pull/573171/head))
Merge: [`24c44604a42a06595fca258cb91818244989eaef`](https://github.com/NixOS/nixpkgs/commit/24c44604a42a06595fca258cb91818244989eaef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39436359524/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ayrwggxgmk9d6vrwp33xbb3dnk7f5pq6-pbm-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ilw16gx18ya5swz3z43gliimiijqdh0z-pbm-1.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pbm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pbm

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
