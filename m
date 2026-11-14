From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mt32emu-smf2wav: 1.9.3 -> 1.9.4
Date: Sat, 14 Nov 2026 08:21:22 +0000
Message-ID: <587870.c6874460728@nixpkgs.nixlore.dev>
In-Reply-To: <587870@nixpkgs.nixlore.dev>
References: <587870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587870#issuecomment-6874460728
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587870`
Commit: [`c7029cfa4644be85ed63eb894d1e5cc1bbb2bd60`](https://github.com/NixOS/nixpkgs/commit/c7029cfa4644be85ed63eb894d1e5cc1bbb2bd60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7029cfa4644be85ed63eb894d1e5cc1bbb2bd60..pull/587870/head))
Merge: [`05a196fcaa9bf0d288be2389e0dcaada37831ef4`](https://github.com/NixOS/nixpkgs/commit/05a196fcaa9bf0d288be2389e0dcaada37831ef4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43575059144/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynl2lmqx7d6xvxhscjpsxkj3brfnpj5m-mt32emu-smf2wav-1.9.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nkhi2sw65v5srwjrvsddfcwxx3b3n49d-mt32emu-smf2wav-1.9.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7wfq3s973rvjh2d6lk39lb9bzzp5j5mc-mt32emu-smf2wav-1.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mt32emu-smf2wav

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mt32emu-smf2wav

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mt32emu-smf2wav
