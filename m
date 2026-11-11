From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-source-record: 0.4.8 -> 0.5.0
Date: Wed, 11 Nov 2026 11:48:00 +0000
Message-ID: <584374.c6794982774@nixpkgs.nixlore.dev>
In-Reply-To: <584374@nixpkgs.nixlore.dev>
References: <584374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584374#issuecomment-6794982774
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584374`
Commit: [`ccee90f1a936858d72e561eceb72801867869f65`](https://github.com/NixOS/nixpkgs/commit/ccee90f1a936858d72e561eceb72801867869f65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccee90f1a936858d72e561eceb72801867869f65..pull/584374/head))
Merge: [`2a7de68938976cfd7de156887b13359dc60cc161`](https://github.com/NixOS/nixpkgs/commit/2a7de68938976cfd7de156887b13359dc60cc161)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43014607781/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lcry5r7r8ibd7675zgx3x1hlmy6r2nss-obs-source-record-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5w87xx6whg6m41pybszviw7d03h0hs0j-obs-source-record-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- obs-studio-plugins.obs-source-record

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- obs-studio-plugins.obs-source-record
