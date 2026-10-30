From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bngblaster: 0.9.39 -> 1.0.2
Date: Fri, 30 Oct 2026 06:34:08 +0000
Message-ID: <574608.c6516581192@nixpkgs.nixlore.dev>
In-Reply-To: <574608@nixpkgs.nixlore.dev>
References: <574608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574608#issuecomment-6516581192
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 574608`
Commit: [`c6f97b8092caba5c790a365580e2880f210be149`](https://github.com/NixOS/nixpkgs/commit/c6f97b8092caba5c790a365580e2880f210be149) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6f97b8092caba5c790a365580e2880f210be149..pull/574608/head))
Merge: [`497dcc4238b2b4763fce8fe5ff72a9db611e47a5`](https://github.com/NixOS/nixpkgs/commit/497dcc4238b2b4763fce8fe5ff72a9db611e47a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41014564306/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6dpfh8cpp5siix97ws08fhnarmjk881x-bngblaster-1.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ya9y737hvf82lk0s4dmgzw8ryg3r275j-bngblaster-1.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bngblaster

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bngblaster
