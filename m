From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokemmo-installer: drop, pokemmo: init at 32920
Date: Thu, 20 Aug 2026 20:13:43 +0000
Message-ID: <554418.c5361146571@nixpkgs.nixlore.dev>
In-Reply-To: <554418@nixpkgs.nixlore.dev>
References: <554418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554418#issuecomment-5361146571
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 554418`
Commit: [`5e9b9725e2e9b6d3b662e95fbf3356b074bcf8ae`](https://github.com/NixOS/nixpkgs/commit/5e9b9725e2e9b6d3b662e95fbf3356b074bcf8ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e9b9725e2e9b6d3b662e95fbf3356b074bcf8ae..pull/554418/head))
Merge: [`380a1783aeb457d89675b5546b28944f0dbd76bb`](https://github.com/NixOS/nixpkgs/commit/380a1783aeb457d89675b5546b28944f0dbd76bb)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/32412386108/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/86553n8007y32mdcprg15p682zkyksva-pokemmo-32920
```
---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- pokemmo
