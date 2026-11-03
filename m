From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edhm-ui: 3.0.74 -> 3.0.75
Date: Tue, 03 Nov 2026 04:14:52 +0000
Message-ID: <582376.c6595288910@nixpkgs.nixlore.dev>
In-Reply-To: <582376@nixpkgs.nixlore.dev>
References: <582376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582376#issuecomment-6595288910
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582376`
Commit: [`9105e685dab6ba4fe5318af3c562525533ce9543`](https://github.com/NixOS/nixpkgs/commit/9105e685dab6ba4fe5318af3c562525533ce9543) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9105e685dab6ba4fe5318af3c562525533ce9543..pull/582376/head))
Merge: [`fda060673ed769cf7388eb7d7072c66d34d9916a`](https://github.com/NixOS/nixpkgs/commit/fda060673ed769cf7388eb7d7072c66d34d9916a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41576783440/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nnf1adbx6lvc5p9sj39mx3j16v7w1jfa-edhm-ui-3.0.75
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- edhm-ui

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
