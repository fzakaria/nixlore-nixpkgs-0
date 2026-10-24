From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dislocker: 0.7.3-unstable-2026-08-31 -> 0.7.4-unstable-2026-10-21
Date: Sat, 24 Oct 2026 23:47:45 +0000
Message-ID: <577663.c6391050683@nixpkgs.nixlore.dev>
In-Reply-To: <577663@nixpkgs.nixlore.dev>
References: <577663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577663#issuecomment-6391050683
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577663`
Commit: [`3fefe3531e1bc9f5ac6730c3262c1c7f2c0cf540`](https://github.com/NixOS/nixpkgs/commit/3fefe3531e1bc9f5ac6730c3262c1c7f2c0cf540) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fefe3531e1bc9f5ac6730c3262c1c7f2c0cf540..pull/577663/head))
Merge: [`4489d14ad1b5e84e670107095eb7dd9cb2c7fc69`](https://github.com/NixOS/nixpkgs/commit/4489d14ad1b5e84e670107095eb7dd9cb2c7fc69)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40144010673/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mdaz7yc9a4niadb3vcgzr35ddnlh4hma-dislocker-0.7.4-unstable-2026-10-21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wynhxmbr14vvf9yi69a7bp2jpy5qfcvc-dislocker-0.7.4-unstable-2026-10-21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dislocker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dislocker
