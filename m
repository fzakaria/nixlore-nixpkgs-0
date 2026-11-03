From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobfuse: 2.5.5 -> 2.5.6
Date: Tue, 03 Nov 2026 05:31:00 +0000
Message-ID: <581267.c6596257657@nixpkgs.nixlore.dev>
In-Reply-To: <581267@nixpkgs.nixlore.dev>
References: <581267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581267#issuecomment-6596257657
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581267`
Commit: [`5917524a3364b34027a08eec956efda311de7a1c`](https://github.com/NixOS/nixpkgs/commit/5917524a3364b34027a08eec956efda311de7a1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5917524a3364b34027a08eec956efda311de7a1c..pull/581267/head))
Merge: [`7e9f794922da7afe13e3a98ad7df4bbc21858b73`](https://github.com/NixOS/nixpkgs/commit/7e9f794922da7afe13e3a98ad7df4bbc21858b73)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41584056712/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cx29wji6c82b58q9c138v3fs9jrfi544-blobfuse-2.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6kw8vfh2nq6f2p09s95r2hg20fc9v39j-blobfuse-2.5.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- blobfuse

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- blobfuse
