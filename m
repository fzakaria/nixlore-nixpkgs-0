From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] romm: 5.2.0 -> 5.4.1
Date: Sat, 24 Oct 2026 22:14:36 +0000
Message-ID: <572931.c6390199799@nixpkgs.nixlore.dev>
In-Reply-To: <572931@nixpkgs.nixlore.dev>
References: <572931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572931#issuecomment-6390199799
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572931`
Commit: [`b43310fab7f5691ec11ddbed3adabc3abaa37372`](https://github.com/NixOS/nixpkgs/commit/b43310fab7f5691ec11ddbed3adabc3abaa37372) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b43310fab7f5691ec11ddbed3adabc3abaa37372..pull/572931/head))
Merge: [`872a5915f3932c0635502a48031a1f5d4fc2d3c0`](https://github.com/NixOS/nixpkgs/commit/872a5915f3932c0635502a48031a1f5d4fc2d3c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40137484947/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2259z0q6zjmw9fhq75dwk0hasgx9swi-romm-5.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/26n411y3bgbl64q95m6ndppw3silkbvx-romm-5.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- romm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- romm
