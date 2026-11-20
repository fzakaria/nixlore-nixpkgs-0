From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenwallet: 4.16.1 -> 5.0.4
Date: Fri, 20 Nov 2026 21:09:52 +0000
Message-ID: <590212.c7050689817@nixpkgs.nixlore.dev>
In-Reply-To: <590212@nixpkgs.nixlore.dev>
References: <590212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590212#issuecomment-7050689817
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590212`
Commit: [`c770a9dc111536c856b55c1cd11a024200a075e0`](https://github.com/NixOS/nixpkgs/commit/c770a9dc111536c856b55c1cd11a024200a075e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c770a9dc111536c856b55c1cd11a024200a075e0..pull/590212/head))
Merge: [`2fe90a01811c3932aa15c08631cfd3aa407ea7dc`](https://github.com/NixOS/nixpkgs/commit/2fe90a01811c3932aa15c08631cfd3aa407ea7dc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44817434405/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ldb1li8i2g1hp15896jy951gsp9lg7y-eigenwallet-5.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eigenwallet
