From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 25.1 -> 28.2
Date: Mon, 20 Oct 2025 00:32:14 +0000
Message-ID: <452172.c3420120161@nixpkgs.nixlore.dev>
In-Reply-To: <452172@nixpkgs.nixlore.dev>
References: <452172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452172#issuecomment-3420120161
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452172`
Commit: [`e749c7868f735dc51b2b9547677d75f4b20a0054`](https://github.com/NixOS/nixpkgs/commit/e749c7868f735dc51b2b9547677d75f4b20a0054) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e749c7868f735dc51b2b9547677d75f4b20a0054..pull/452172/head))
Merge: [`809978c86235090a28e0f29c0a39cb7b2e1cdac8`](https://github.com/NixOS/nixpkgs/commit/809978c86235090a28e0f29c0a39cb7b2e1cdac8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18637832517

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452172-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hjc1qjaji2ig6zms1f65ngksnk2bs403-nano-wallet-28.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452172-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v6sr8sikqx3x28q2751j9vck0zzi8f1p-nano-wallet-28.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nano-wallet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nano-wallet

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
