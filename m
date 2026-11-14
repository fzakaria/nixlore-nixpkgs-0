From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunar-client: 3.7.29 -> 3.7.36
Date: Sat, 14 Nov 2026 07:42:03 +0000
Message-ID: <587551.c6873987027@nixpkgs.nixlore.dev>
In-Reply-To: <587551@nixpkgs.nixlore.dev>
References: <587551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587551#issuecomment-6873987027
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587551`
Commit: [`858afdedd88dfa1689119070a211de54dab35409`](https://github.com/NixOS/nixpkgs/commit/858afdedd88dfa1689119070a211de54dab35409) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/858afdedd88dfa1689119070a211de54dab35409..pull/587551/head))
Merge: [`30941196cf5d2e28a4773e57e2bf5c3b052e9f22`](https://github.com/NixOS/nixpkgs/commit/30941196cf5d2e28a4773e57e2bf5c3b052e9f22)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43572147413/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1766yflsdd37fmh04xr7pfi4yjlfsdgm-lunarclient-3.7.36
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lunar-client
