From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-solo5: 1.3.4 -> 1.3.5
Date: Fri, 30 Oct 2026 05:42:45 +0000
Message-ID: <580062.c6515906281@nixpkgs.nixlore.dev>
In-Reply-To: <580062@nixpkgs.nixlore.dev>
References: <580062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580062#issuecomment-6515906281
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580062`
Commit: [`e6f19983941f78d15a582f6fe503d7520acae4b4`](https://github.com/NixOS/nixpkgs/commit/e6f19983941f78d15a582f6fe503d7520acae4b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6f19983941f78d15a582f6fe503d7520acae4b4..pull/580062/head))
Merge: [`556a38dc1fd103a6936b01513cd39ccd750ab8b5`](https://github.com/NixOS/nixpkgs/commit/556a38dc1fd103a6936b01513cd39ccd750ab8b5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41009593189/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gd6axfy6bs88r7b6k8fma7zkkcfh2qwv-ocaml-solo5-1.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.ocaml-solo5 (ocamlPackages_latest.ocaml-solo5)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
