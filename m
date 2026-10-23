From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberduck: 9.2.4.43667 -> 9.5.4.45528
Date: Fri, 23 Oct 2026 22:41:49 +0000
Message-ID: <575993.c6376179318@nixpkgs.nixlore.dev>
In-Reply-To: <575993@nixpkgs.nixlore.dev>
References: <575993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575993#issuecomment-6376179318
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 575993`
Commit: [`881d5516cbf28f2e8e0499567e86774e1ba40094`](https://github.com/NixOS/nixpkgs/commit/881d5516cbf28f2e8e0499567e86774e1ba40094) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/881d5516cbf28f2e8e0499567e86774e1ba40094..pull/575993/head))
Merge: [`23b52e7df580d90492bb80a35599fd83bdefa9e2`](https://github.com/NixOS/nixpkgs/commit/23b52e7df580d90492bb80a35599fd83bdefa9e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40034372852/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/439f9czjbrp6dh2p92wm7jdiwdv0x0cr-cyberduck-9.5.4.45528
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cyberduck
