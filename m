From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio: 3.10.0 -> 3.11.0
Date: Fri, 23 Oct 2026 22:29:06 +0000
Message-ID: <577913.c6376002178@nixpkgs.nixlore.dev>
In-Reply-To: <577913@nixpkgs.nixlore.dev>
References: <577913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577913#issuecomment-6376002178
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577913`
Commit: [`a845563589004b371ebdb626862d6ba8d1d9fc80`](https://github.com/NixOS/nixpkgs/commit/a845563589004b371ebdb626862d6ba8d1d9fc80) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a845563589004b371ebdb626862d6ba8d1d9fc80..pull/577913/head))
Merge: [`89349a4f3453c2a347e1bda18ca57db848b478e0`](https://github.com/NixOS/nixpkgs/commit/89349a4f3453c2a347e1bda18ca57db848b478e0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40032008863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p83clrdzlqycdx3ixbgrjnbi9r3h0pnn-wealthfolio-3.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/403q0vad2fgph39kscvdayz1sk6hd2wl-wealthfolio-3.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wealthfolio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wealthfolio
