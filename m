From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highscore-stella: 0-unstable-2026-06-01 -> 0-unstable-2026-06-27
Date: Fri, 30 Oct 2026 17:04:24 +0000
Message-ID: <530253.c6528590711@nixpkgs.nixlore.dev>
In-Reply-To: <530253@nixpkgs.nixlore.dev>
References: <530253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530253#issuecomment-6528590711
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 530253 --eval local`
Commit: [`1b3922dbda6c16b94a9d926399e4614156246f12`](https://github.com/NixOS/nixpkgs/commit/1b3922dbda6c16b94a9d926399e4614156246f12) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b3922dbda6c16b94a9d926399e4614156246f12..pull/530253/head))
Merge: [`8b34f626d02dbee905e75167397f0452fc0e7f6b`](https://github.com/NixOS/nixpkgs/commit/8b34f626d02dbee905e75167397f0452fc0e7f6b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41093690731/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zs2p1wfzbnbzvjbh931vr9j8wh4gq0ds-highscore-0-unstable-2026-02-01 \
  /nix/store/208mzh9wivcwx37h3w7vjh1qryfa4fm9-highscore-stella-0-unstable-2026-06-27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ml8j9jvw3knqwah9d6y0wg76rgqp8z4w-highscore-stella-0-unstable-2026-06-27 \
  /nix/store/dy05g4f9gl2vxnivixn0ndhk7yv9y5gf-highscore-0-unstable-2026-02-01
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- highscore-stella
- highscore

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- highscore-stella
- highscore
