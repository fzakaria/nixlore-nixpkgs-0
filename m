From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] railway-wallet: 5.24.21 -> 5.26.1
Date: Wed, 21 Oct 2026 06:40:16 +0000
Message-ID: <570615.c6309787542@nixpkgs.nixlore.dev>
In-Reply-To: <570615@nixpkgs.nixlore.dev>
References: <570615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570615#issuecomment-6309787542
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570615`
Commit: [`3907654c575dfa044bf58e81c9e54a96c302e32f`](https://github.com/NixOS/nixpkgs/commit/3907654c575dfa044bf58e81c9e54a96c302e32f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3907654c575dfa044bf58e81c9e54a96c302e32f..pull/570615/head))
Merge: [`e921b1929cc70074934ee068fc43466f51dd37be`](https://github.com/NixOS/nixpkgs/commit/e921b1929cc70074934ee068fc43466f51dd37be)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39556430493/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ypbi23pym0bcchln1vhfa9c7882b3gzm-railway-wallet-5.26.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- railway-wallet

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
