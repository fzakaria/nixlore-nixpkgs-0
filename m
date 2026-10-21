From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jet-pilot: 1.35.0 -> 2.2.2
Date: Wed, 21 Oct 2026 08:46:49 +0000
Message-ID: <570359.c6311896273@nixpkgs.nixlore.dev>
In-Reply-To: <570359@nixpkgs.nixlore.dev>
References: <570359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570359#issuecomment-6311896273
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570359`
Commit: [`5d778928642a971fefaecf1b68fea992f90aef3d`](https://github.com/NixOS/nixpkgs/commit/5d778928642a971fefaecf1b68fea992f90aef3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d778928642a971fefaecf1b68fea992f90aef3d..pull/570359/head))
Merge: [`448dfe13fc0abb5f351b4a5ddb66e856e9275894`](https://github.com/NixOS/nixpkgs/commit/448dfe13fc0abb5f351b4a5ddb66e856e9275894)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39570990742/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mdh4q71ifgxnmh51rch1qbl1pnp0k9bj-jet-pilot-2.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jet-pilot

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
