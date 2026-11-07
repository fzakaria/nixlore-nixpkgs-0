From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcl: 26.2.1.222.1617 -> 26.3.2.330.1443
Date: Sat, 07 Nov 2026 07:24:53 +0000
Message-ID: <558640.c6703889317@nixpkgs.nixlore.dev>
In-Reply-To: <558640@nixpkgs.nixlore.dev>
References: <558640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558640#issuecomment-6703889317
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 558640`
Commit: [`e567aba8c2404a996511772ec6bae22f53fc3e31`](https://github.com/NixOS/nixpkgs/commit/e567aba8c2404a996511772ec6bae22f53fc3e31) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e567aba8c2404a996511772ec6bae22f53fc3e31..pull/558640/head))
Merge: [`760a32616122593770b00533ce022ed250f92fc6`](https://github.com/NixOS/nixpkgs/commit/760a32616122593770b00533ce022ed250f92fc6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42351053947/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jq25scp1l9whnyqg7zyjdhscgrlj1mqs-sqlcl-26.3.1.301.1413
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sqlcl

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
