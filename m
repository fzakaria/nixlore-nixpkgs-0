From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkd3d-proton: 2.14.1 -> 3.0.1
Date: Sat, 24 Oct 2026 04:16:38 +0000
Message-ID: <522873.c6379750175@nixpkgs.nixlore.dev>
In-Reply-To: <522873@nixpkgs.nixlore.dev>
References: <522873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522873#issuecomment-6379750175
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 522873 --eval local`
Commit: [`838bf5a38a20ebfddf4e6d4b024caacbdf315780`](https://github.com/NixOS/nixpkgs/commit/838bf5a38a20ebfddf4e6d4b024caacbdf315780) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/838bf5a38a20ebfddf4e6d4b024caacbdf315780..pull/522873/head))
Merge: [`dbb21eb8aab874a7c41d840eca6d285cae0e3b34`](https://github.com/NixOS/nixpkgs/commit/dbb21eb8aab874a7c41d840eca6d285cae0e3b34)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40060818067/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xrh7bx7wwgh1knsl04n0gl6kd75qcdsv-vkd3d-proton-3.0.1 \
  /nix/store/fnnvwvfwgci7glpryvrbra1j439y580p-vkd3d-proton-3.0.1-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vkd3d-proton

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
