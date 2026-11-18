From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img4tool: 218 -> 227
Date: Wed, 18 Nov 2026 18:47:09 +0000
Message-ID: <589358.c6988207559@nixpkgs.nixlore.dev>
In-Reply-To: <589358@nixpkgs.nixlore.dev>
References: <589358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589358#issuecomment-6988207559
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589358`
Commit: [`0a059712a94801ea747f752affbf92ce423b3314`](https://github.com/NixOS/nixpkgs/commit/0a059712a94801ea747f752affbf92ce423b3314) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a059712a94801ea747f752affbf92ce423b3314..pull/589358/head))
Merge: [`b1efca478fb5b10c6ace9d0c52e7035a1c652e4c`](https://github.com/NixOS/nixpkgs/commit/b1efca478fb5b10c6ace9d0c52e7035a1c652e4c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44372920486/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fgamixkq367sjhvpzki2rzrhk9iimbz1-img4tool-227
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cpn1cfk459a5hazsjfcq12xyjydm1pic-img4tool-227
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- img4tool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- img4tool
