From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyroflow: 1.6.3 -> 1.7.0
Date: Wed, 18 Nov 2026 23:03:32 +0000
Message-ID: <589482.c6994209967@nixpkgs.nixlore.dev>
In-Reply-To: <589482@nixpkgs.nixlore.dev>
References: <589482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589482#issuecomment-6994209967
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589482`
Commit: [`5653b4eec3691c1c3b2a701e9d8f02aa3b1d6844`](https://github.com/NixOS/nixpkgs/commit/5653b4eec3691c1c3b2a701e9d8f02aa3b1d6844) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5653b4eec3691c1c3b2a701e9d8f02aa3b1d6844..pull/589482/head))
Merge: [`f9d6d4e927a49dd570b20c26a9e3599414c73955`](https://github.com/NixOS/nixpkgs/commit/f9d6d4e927a49dd570b20c26a9e3599414c73955)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44402956453/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hr072d6fnmnwq54rqjva9dp503cr0lwx-gyroflow-1.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mlafymay06wsil3g2x6pcp8cqcjwlfn1-gyroflow-1.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gyroflow

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gyroflow
