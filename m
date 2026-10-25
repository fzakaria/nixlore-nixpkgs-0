From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hax11: 0-unstable-2025-04-29 -> 0-unstable-2026-11-12
Date: Sun, 25 Oct 2026 00:08:58 +0000
Message-ID: <577345.c6391239348@nixpkgs.nixlore.dev>
In-Reply-To: <577345@nixpkgs.nixlore.dev>
References: <577345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577345#issuecomment-6391239348
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577345`
Commit: [`55089e6feae365bd9afbc6f5c6e256d44dc53ae5`](https://github.com/NixOS/nixpkgs/commit/55089e6feae365bd9afbc6f5c6e256d44dc53ae5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55089e6feae365bd9afbc6f5c6e256d44dc53ae5..pull/577345/head))
Merge: [`b0996c10d8cb40e885d1ba948cdd016a7db87213`](https://github.com/NixOS/nixpkgs/commit/b0996c10d8cb40e885d1ba948cdd016a7db87213)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40145412402/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a5inx706p653hinaqcpbvqff29cb6yl6-hax11-0-unstable-2026-10-11 \
  /nix/store/6lbgs2i29zrwfxmznbbaz992jz3jfl9f-hax11-0-unstable-2026-10-11-doc
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hax11

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
