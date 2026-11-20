From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradingview: 3.5.0 -> 3.5.1
Date: Fri, 20 Nov 2026 21:06:32 +0000
Message-ID: <590224.c7050622650@nixpkgs.nixlore.dev>
In-Reply-To: <590224@nixpkgs.nixlore.dev>
References: <590224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590224#issuecomment-7050622650
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590224`
Commit: [`e734ffdeef943fcfe627ebb6ce1af54c0e525a4a`](https://github.com/NixOS/nixpkgs/commit/e734ffdeef943fcfe627ebb6ce1af54c0e525a4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e734ffdeef943fcfe627ebb6ce1af54c0e525a4a..pull/590224/head))
Merge: [`12f83174363a6fb8b221afe19b46fe4beda565a4`](https://github.com/NixOS/nixpkgs/commit/12f83174363a6fb8b221afe19b46fe4beda565a4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44816961101/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5qz9wbhfm90xj0f8r8n3gg87m7y8vp0s-tradingview-3.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tradingview
