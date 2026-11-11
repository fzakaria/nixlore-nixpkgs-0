From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reqable: 3.3.6 -> 3.3.11
Date: Wed, 11 Nov 2026 11:18:29 +0000
Message-ID: <585418.c6794403763@nixpkgs.nixlore.dev>
In-Reply-To: <585418@nixpkgs.nixlore.dev>
References: <585418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585418#issuecomment-6794403763
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585418`
Commit: [`9b19e69c95d76579dd5bc371452c790ad607018d`](https://github.com/NixOS/nixpkgs/commit/9b19e69c95d76579dd5bc371452c790ad607018d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b19e69c95d76579dd5bc371452c790ad607018d..pull/585418/head))
Merge: [`4b48026b6587fa8f659d4de69914075fed33eef8`](https://github.com/NixOS/nixpkgs/commit/4b48026b6587fa8f659d4de69914075fed33eef8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43010518524/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lw6bv1qinv57fhk52mw0jaibflappiqc-reqable-3.3.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reqable
