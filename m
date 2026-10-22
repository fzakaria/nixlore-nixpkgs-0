From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: 5.0.3.0 -> 5.0.4.2
Date: Thu, 22 Oct 2026 08:51:45 +0000
Message-ID: <565852.c6336741989@nixpkgs.nixlore.dev>
In-Reply-To: <565852@nixpkgs.nixlore.dev>
References: <565852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565852#issuecomment-6336741989
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565852`
Commit: [`5f40ce6d13235f858daa0ac75c7163296de76be0`](https://github.com/NixOS/nixpkgs/commit/5f40ce6d13235f858daa0ac75c7163296de76be0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f40ce6d13235f858daa0ac75c7163296de76be0..pull/565852/head))
Merge: [`daa857bc948648ca7b1e95164a38a16f851e98b5`](https://github.com/NixOS/nixpkgs/commit/daa857bc948648ca7b1e95164a38a16f851e98b5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39750462739/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9d1sgd8kxpccqgi403vpi4ycfzf5a9nd-amnezia-vpn-5.0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a1dkbnp7gmk98anvmd5k82wv0b3zrfhs-amnezia-vpn-5.0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amnezia-vpn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amnezia-vpn

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
