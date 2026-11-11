From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stashcat: 6.57.0 -> 6.58.0
Date: Wed, 11 Nov 2026 10:55:04 +0000
Message-ID: <585983.c6793925904@nixpkgs.nixlore.dev>
In-Reply-To: <585983@nixpkgs.nixlore.dev>
References: <585983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585983#issuecomment-6793925904
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585983`
Commit: [`ec384e4e1b3c87064aad62dc6a2d04dbd1ea2abe`](https://github.com/NixOS/nixpkgs/commit/ec384e4e1b3c87064aad62dc6a2d04dbd1ea2abe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec384e4e1b3c87064aad62dc6a2d04dbd1ea2abe..pull/585983/head))
Merge: [`2ef6e7ffaf6330f6cf638752699ccd9c555c7b28`](https://github.com/NixOS/nixpkgs/commit/2ef6e7ffaf6330f6cf638752699ccd9c555c7b28)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43007292865/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q6nyy209pnigwb7rad2zrw0jpiwlawss-stashcat-6.58.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stashcat
