From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surface-control: 0.5.0-1 -> 0.5.1-1
Date: Mon, 19 Oct 2026 11:14:47 +0000
Message-ID: <575711.c6265907743@nixpkgs.nixlore.dev>
In-Reply-To: <575711@nixpkgs.nixlore.dev>
References: <575711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575711#issuecomment-6265907743
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575711`
Commit: [`7af2303c42d63fbfa18df2e789fb75e500be9def`](https://github.com/NixOS/nixpkgs/commit/7af2303c42d63fbfa18df2e789fb75e500be9def) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7af2303c42d63fbfa18df2e789fb75e500be9def..pull/575711/head))
Merge: [`3440843a933e8e83a5c553fedfcdc61380635225`](https://github.com/NixOS/nixpkgs/commit/3440843a933e8e83a5c553fedfcdc61380635225)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39242774675/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q7xqwxkhbka51q02fbz6qfpcdd5mqc13-surface-control-0.5.1-1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1axsl3lgrgmfad7cx0chc9mqfc2cw9nf-surface-control-0.5.1-1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- surface-control

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- surface-control

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
