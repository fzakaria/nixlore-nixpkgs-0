From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: 1.3.7 -> 1.3.9
Date: Sat, 24 Oct 2026 22:14:11 +0000
Message-ID: <572913.c6390195794@nixpkgs.nixlore.dev>
In-Reply-To: <572913@nixpkgs.nixlore.dev>
References: <572913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572913#issuecomment-6390195794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572913`
Commit: [`516ee492a31dfba767183a906493277fbfdf8e2c`](https://github.com/NixOS/nixpkgs/commit/516ee492a31dfba767183a906493277fbfdf8e2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/516ee492a31dfba767183a906493277fbfdf8e2c..pull/572913/head))
Merge: [`8ece625e6c93718dbb330d1756f85dac026f1684`](https://github.com/NixOS/nixpkgs/commit/8ece625e6c93718dbb330d1756f85dac026f1684)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40137436028/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yrabbmsbxws9qrqz4maxxh3vwkqsil02-hey-mail-1.3.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hey-mail

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
