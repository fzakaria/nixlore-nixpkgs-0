From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star-history: 1.0.32 -> 1.0.33
Date: Thu, 22 Oct 2026 10:39:01 +0000
Message-ID: <568571.c6338737084@nixpkgs.nixlore.dev>
In-Reply-To: <568571@nixpkgs.nixlore.dev>
References: <568571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568571#issuecomment-6338737084
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568571`
Commit: [`db061b3f29349cc83935437334212b633393eba8`](https://github.com/NixOS/nixpkgs/commit/db061b3f29349cc83935437334212b633393eba8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db061b3f29349cc83935437334212b633393eba8..pull/568571/head))
Merge: [`3e23df3b7668f381950295f5c9afc0db9180ec10`](https://github.com/NixOS/nixpkgs/commit/3e23df3b7668f381950295f5c9afc0db9180ec10)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39647454582/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a1h8wdx38i95f98xmrbpqf8r96r89zg9-star-history-1.0.33
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xlg1bm3ld0hwv0ja3vjl3xwarcf76ng7-star-history-1.0.33
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/27jsvixfzpf4hmqnk1r598xqkri42cxn-star-history-1.0.33
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- star-history

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- star-history

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- star-history
