From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: 0-unstable-2026-08-16 -> 0-unstable-2026-11-21
Date: Fri, 23 Oct 2026 05:12:09 +0000
Message-ID: <557344.c6357917137@nixpkgs.nixlore.dev>
In-Reply-To: <557344@nixpkgs.nixlore.dev>
References: <557344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557344#issuecomment-6357917137
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557344`
Commit: [`8ab41ee0a1d2ed0a9844ff04d4ce9f33101d5270`](https://github.com/NixOS/nixpkgs/commit/8ab41ee0a1d2ed0a9844ff04d4ce9f33101d5270) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ab41ee0a1d2ed0a9844ff04d4ce9f33101d5270..pull/557344/head))
Merge: [`753ad2893484e36cf14c6bd784bde45410fb9719`](https://github.com/NixOS/nixpkgs/commit/753ad2893484e36cf14c6bd784bde45410fb9719)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39903595252/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4hg8biakgrhj3m6c1lswh5l0j6dvsm51-airwindows-0-unstable-2026-10-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rq4kwchfb7r7kmf6brhhiyjz4swb9wah-airwindows-0-unstable-2026-10-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- airwindows

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- airwindows

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
