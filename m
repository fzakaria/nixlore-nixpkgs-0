From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 6.7.0.3 -> 6.7.1.0
Date: Sun, 29 Nov 2026 10:09:29 +0000
Message-ID: <594931.c7254246542@nixpkgs.nixlore.dev>
In-Reply-To: <594931@nixpkgs.nixlore.dev>
References: <594931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594931#issuecomment-7254246542
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594931`
Commit: [`22944e14cec4c8e75f4a0fc3c228ad9a3fae2ca3`](https://github.com/NixOS/nixpkgs/commit/22944e14cec4c8e75f4a0fc3c228ad9a3fae2ca3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22944e14cec4c8e75f4a0fc3c228ad9a3fae2ca3..pull/594931/head))
Merge: [`705c22f0f48c87af9ca1615d6a767b6fa1516bf8`](https://github.com/NixOS/nixpkgs/commit/705c22f0f48c87af9ca1615d6a767b6fa1516bf8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46249483003/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s1mhfszkk157a4mnx0g80d17xi4400p3-megasync-6.7.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- megasync
