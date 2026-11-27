From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.53.287 -> 4.53.292
Date: Fri, 27 Nov 2026 04:57:46 +0000
Message-ID: <593721.c7210234861@nixpkgs.nixlore.dev>
In-Reply-To: <593721@nixpkgs.nixlore.dev>
References: <593721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593721#issuecomment-7210234861
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593721`
Commit: [`7fa3eed63c15cb6b2a3a3beae1fad32344dca68a`](https://github.com/NixOS/nixpkgs/commit/7fa3eed63c15cb6b2a3a3beae1fad32344dca68a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7fa3eed63c15cb6b2a3a3beae1fad32344dca68a..pull/593721/head))
Merge: [`b92bf3ca928521cac8cf879d667aef9acc47414e`](https://github.com/NixOS/nixpkgs/commit/b92bf3ca928521cac8cf879d667aef9acc47414e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45942449116/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hh9pn23zi644rab8lawrmd27cy63dpnb-slack-4.53.292
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m7m3ym70rnlwhjnan8pvdmqxhlw36prk-slack-4.53.292
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slack

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slack
