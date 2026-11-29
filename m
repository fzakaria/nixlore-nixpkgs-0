From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quarkdown: 2.7.0 -> 2.8.0
Date: Sun, 29 Nov 2026 05:47:13 +0000
Message-ID: <594850.c7251459066@nixpkgs.nixlore.dev>
In-Reply-To: <594850@nixpkgs.nixlore.dev>
References: <594850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594850#issuecomment-7251459066
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594850`
Commit: [`905c5bb6d773f020188392a949441ef715e6fbf4`](https://github.com/NixOS/nixpkgs/commit/905c5bb6d773f020188392a949441ef715e6fbf4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/905c5bb6d773f020188392a949441ef715e6fbf4..pull/594850/head))
Merge: [`7a2df018a75dc404b22046ae443ba31ffee9bd2c`](https://github.com/NixOS/nixpkgs/commit/7a2df018a75dc404b22046ae443ba31ffee9bd2c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230249204/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d6cb9q9qj88k6y71swysd3z77zflfhvw-quarkdown-2.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sli7n79l7535b52fqgncfc0xgb2kcyyg-quarkdown-2.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- quarkdown

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- quarkdown
