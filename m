From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.82 -> 0.9.82.2
Date: Sat, 14 Nov 2026 22:46:21 +0000
Message-ID: <588006.c6885399273@nixpkgs.nixlore.dev>
In-Reply-To: <588006@nixpkgs.nixlore.dev>
References: <588006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588006#issuecomment-6885399273
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588006`
Commit: [`79be15c050e76ca827fadc65551863985ec95b57`](https://github.com/NixOS/nixpkgs/commit/79be15c050e76ca827fadc65551863985ec95b57) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79be15c050e76ca827fadc65551863985ec95b57..pull/588006/head))
Merge: [`efbcac77e016721015a9ada01c768723b81b1a0b`](https://github.com/NixOS/nixpkgs/commit/efbcac77e016721015a9ada01c768723b81b1a0b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43649613967/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/81a5mrmx61zlx4z656lgx47ijf415xrm-firejail-0.9.82.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qcighm7z4547zv8n66h4cxl2rc3bshpm-firejail-0.9.82.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- firejail

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- firejail
