From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-micro-benchmarks: 7.5.2 -> 7.5.3
Date: Sat, 07 Nov 2026 07:10:28 +0000
Message-ID: <584000.c6703757524@nixpkgs.nixlore.dev>
In-Reply-To: <584000@nixpkgs.nixlore.dev>
References: <584000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584000#issuecomment-6703757524
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584000`
Commit: [`826a6f1b3bb7376cf6cfa8691087c29e4992dd56`](https://github.com/NixOS/nixpkgs/commit/826a6f1b3bb7376cf6cfa8691087c29e4992dd56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/826a6f1b3bb7376cf6cfa8691087c29e4992dd56..pull/584000/head))
Merge: [`de98d072173d7d20a0adcc7f06e3e45bd0ad307b`](https://github.com/NixOS/nixpkgs/commit/de98d072173d7d20a0adcc7f06e3e45bd0ad307b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42349967154/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/drkdw6gcmhfvd86ar6lyv64pkkj4psrs-osu-micro-benchmarks-7.5.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c53awybnmrhvbk3vnhiav150hnyw58f2-osu-micro-benchmarks-7.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- osu-micro-benchmarks

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- osu-micro-benchmarks
