From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Sun, 05 Apr 2026 20:49:32 +0000
Message-ID: <504588.c4189507385@nixpkgs.nixlore.dev>
In-Reply-To: <504588@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#issuecomment-4189507385
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504588`
Commit: [`f7380b591ee431b359421a09f5a88ff541a245cc`](https://github.com/NixOS/nixpkgs/commit/f7380b591ee431b359421a09f5a88ff541a245cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7380b591ee431b359421a09f5a88ff541a245cc..pull/504588/head))
Merge: [`5271681753582c994290b8f0a523027affe5ad07`](https://github.com/NixOS/nixpkgs/commit/5271681753582c994290b8f0a523027affe5ad07)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/24009845122

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504588-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ans97xw899bnrdlbqq0mw68qn6p2ffzh-kasane-0.4.0
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kasane
