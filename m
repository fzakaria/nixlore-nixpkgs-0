From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.frigidaire: 0.1.43 -> 1.0.0b2
Date: Thu, 22 Oct 2026 17:38:13 +0000
Message-ID: <563280.c6347204499@nixpkgs.nixlore.dev>
In-Reply-To: <563280@nixpkgs.nixlore.dev>
References: <563280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563280#issuecomment-6347204499
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563280`
Commit: [`2469bcd2e5e0e243d0ae3493a884a5574a3c318d`](https://github.com/NixOS/nixpkgs/commit/2469bcd2e5e0e243d0ae3493a884a5574a3c318d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2469bcd2e5e0e243d0ae3493a884a5574a3c318d..pull/563280/head))
Merge: [`4457e9bf038bf6786e1b711e825d8fc3f88eca5f`](https://github.com/NixOS/nixpkgs/commit/4457e9bf038bf6786e1b711e825d8fc3f88eca5f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39819653954/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6y72pkibz7lhr2mpcdajnm9nms5anbdm-python3.14-bm1549-frigidaire-1.0.0b2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x3y98hq8iywc2dshgq5imns4fxrnhcnl-python3.14-bm1549-frigidaire-1.0.0b2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.frigidaire

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.frigidaire

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
