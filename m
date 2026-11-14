From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: 4.24.1 -> 4.28.0
Date: Sat, 14 Nov 2026 22:45:15 +0000
Message-ID: <588016.c6885386216@nixpkgs.nixlore.dev>
In-Reply-To: <588016@nixpkgs.nixlore.dev>
References: <588016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588016#issuecomment-6885386216
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588016`
Commit: [`6784813d5424a6db508a638c9b0f6e71aa48df34`](https://github.com/NixOS/nixpkgs/commit/6784813d5424a6db508a638c9b0f6e71aa48df34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6784813d5424a6db508a638c9b0f6e71aa48df34..pull/588016/head))
Merge: [`ca7833ed10cdd3181142f446198530c7c8ac3221`](https://github.com/NixOS/nixpkgs/commit/ca7833ed10cdd3181142f446198530c7c8ac3221)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43649488891/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wq7q1rw8blfbcx42wjf709qacdpfnrqy-ledger-live-desktop-4.28.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ledger-live-desktop
