From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: 26.2.4 -> 26.2.6
Date: Sat, 14 Nov 2026 07:40:14 +0000
Message-ID: <587681.c6873963793@nixpkgs.nixlore.dev>
In-Reply-To: <587681@nixpkgs.nixlore.dev>
References: <587681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587681#issuecomment-6873963793
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587681`
Commit: [`5a169b317929e4523af56fc806dacc8138c088d9`](https://github.com/NixOS/nixpkgs/commit/5a169b317929e4523af56fc806dacc8138c088d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a169b317929e4523af56fc806dacc8138c088d9..pull/587681/head))
Merge: [`4896f7dfe60a8095afed69b91873259d13f5b772`](https://github.com/NixOS/nixpkgs/commit/4896f7dfe60a8095afed69b91873259d13f5b772)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43571952221/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/il8asg34dzd9in3kg9b32amicb4fh9iw-plasticity-26.2.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- plasticity
