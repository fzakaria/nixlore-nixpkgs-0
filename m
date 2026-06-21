From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fire-alpaca: init at 2.16.3
Date: Sun, 21 Jun 2026 04:48:18 +0000
Message-ID: <533820.c4760939995@nixpkgs.nixlore.dev>
In-Reply-To: <533820@nixpkgs.nixlore.dev>
References: <533820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533820#issuecomment-4760939995
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533820`
Commit: [`ce0a5d54c4578fe75014873c9f2f16f305037d90`](https://github.com/NixOS/nixpkgs/commit/ce0a5d54c4578fe75014873c9f2f16f305037d90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce0a5d54c4578fe75014873c9f2f16f305037d90..pull/533820/head))
Merge: [`76d9d50725f6124ff6220e21c21cf2b079e400ae`](https://github.com/NixOS/nixpkgs/commit/76d9d50725f6124ff6220e21c21cf2b079e400ae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/27893786527/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jvjnzyajks47ml5b8an62pzgzh3wifiy-fire-alpaca-2.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fire-alpaca
