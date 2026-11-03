From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] descent3-unwrapped: 1.5.0-beta-unstable-2026-09-16 -> 1.5.0-beta-unstable-2026-11-10
Date: Tue, 03 Nov 2026 05:24:42 +0000
Message-ID: <581416.c6596177410@nixpkgs.nixlore.dev>
In-Reply-To: <581416@nixpkgs.nixlore.dev>
References: <581416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581416#issuecomment-6596177410
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581416`
Commit: [`5a5f36d8fbb4fae0b968e45def37cb9b19079ba2`](https://github.com/NixOS/nixpkgs/commit/5a5f36d8fbb4fae0b968e45def37cb9b19079ba2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a5f36d8fbb4fae0b968e45def37cb9b19079ba2..pull/581416/head))
Merge: [`86018e908c8790469151479810c2a459af0e640f`](https://github.com/NixOS/nixpkgs/commit/86018e908c8790469151479810c2a459af0e640f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41583174973/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qr9yzvhgmdjbrswva8k1dfj5k2ag5hy6-descent3-unwrapped-1.5.0-beta-unstable-2026-10-23 \
  /nix/store/2rppgbx834sj8xdf5vph8hmyxmk87khp-descent3-1.5.0-beta-unstable-2026-10-23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bwvdrhzr4jwpl56964hi01pnhzk9m50m-descent3-1.5.0-beta-unstable-2026-10-23 \
  /nix/store/s07gav61bhyqj0idvdaj87k6rkssqc2v-descent3-unwrapped-1.5.0-beta-unstable-2026-10-23
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- descent3-unwrapped
- descent3

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- descent3-unwrapped
- descent3
