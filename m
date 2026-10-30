From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airtame: 4.16.0 -> 4.16.1
Date: Fri, 30 Oct 2026 05:09:32 +0000
Message-ID: <580762.c6515489310@nixpkgs.nixlore.dev>
In-Reply-To: <580762@nixpkgs.nixlore.dev>
References: <580762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580762#issuecomment-6515489310
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580762`
Commit: [`6f42bcdb06bf64efd49c73a1b3d332e67092a325`](https://github.com/NixOS/nixpkgs/commit/6f42bcdb06bf64efd49c73a1b3d332e67092a325) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f42bcdb06bf64efd49c73a1b3d332e67092a325..pull/580762/head))
Merge: [`ed673d04da958e5a3e76fff975c6ce8d7c516c61`](https://github.com/NixOS/nixpkgs/commit/ed673d04da958e5a3e76fff975c6ce8d7c516c61)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006633309/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0sss80ivx8im8fxdn6k5pb5xyhmjlm2b-airtame-application-4.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j4m3489ijx12p5qs18g20qma1p2f0j7g-airtame-application-4.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- airtame

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- airtame
