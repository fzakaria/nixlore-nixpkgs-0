From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jadx: 1.5.5 -> 1.5.6
Date: Sun, 19 Jul 2026 06:24:41 +0000
Message-ID: <543418.c5014694524@nixpkgs.nixlore.dev>
In-Reply-To: <543418@nixpkgs.nixlore.dev>
References: <543418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543418#issuecomment-5014694524
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543418`
Commit: [`e4378c08cc72a70d162338ea60930434477982a3`](https://github.com/NixOS/nixpkgs/commit/e4378c08cc72a70d162338ea60930434477982a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4378c08cc72a70d162338ea60930434477982a3..pull/543418/head))
Merge: [`8f108efafdd01c541b047c5c59044733ef70899f`](https://github.com/NixOS/nixpkgs/commit/8f108efafdd01c541b047c5c59044733ef70899f)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/29676229160/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/7d6cdqf4qz67lpd6b1kdgy80wyb140h3-jadx-1.5.6 \
  /nix/store/i08zaxvn5laf8frnhfsm82jzclfzq29k-apkleaks-2.6.3-dist \
  /nix/store/wzb21qvz28fa295i9z02bkm4isbyzcn7-apkleaks-2.6.3
```
---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- apkleaks
- jadx
