From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-scq30: 2.12.0 -> 2.13.0
Date: Sun, 25 Oct 2026 02:00:07 +0000
Message-ID: <576144.c6392218134@nixpkgs.nixlore.dev>
In-Reply-To: <576144@nixpkgs.nixlore.dev>
References: <576144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576144#issuecomment-6392218134
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576144`
Commit: [`e1010e52e40f67b96af41d020bb8bd97fb5b017a`](https://github.com/NixOS/nixpkgs/commit/e1010e52e40f67b96af41d020bb8bd97fb5b017a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1010e52e40f67b96af41d020bb8bd97fb5b017a..pull/576144/head))
Merge: [`6a422157c648da651733881b10c68bc08480b70c`](https://github.com/NixOS/nixpkgs/commit/6a422157c648da651733881b10c68bc08480b70c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40151593083/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q8fyhdq8774m9alk785dpv1i81xjax82-open-scq30-2.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aby94nczc8is1ndr486wlqac3w61xx99-open-scq30-2.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- open-scq30

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- open-scq30
