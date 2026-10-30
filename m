From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tartan: 0.3.0-unstable-2025-01-07 -> 0.3.0-unstable-2025-11-09
Date: Fri, 30 Oct 2026 17:04:11 +0000
Message-ID: <522629.c6528586376@nixpkgs.nixlore.dev>
In-Reply-To: <522629@nixpkgs.nixlore.dev>
References: <522629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522629#issuecomment-6528586376
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 522629 --eval local`
Commit: [`fbc4d3f84b3b1fde312e795fc8ffe02d4e2292a0`](https://github.com/NixOS/nixpkgs/commit/fbc4d3f84b3b1fde312e795fc8ffe02d4e2292a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fbc4d3f84b3b1fde312e795fc8ffe02d4e2292a0..pull/522629/head))
Merge: [`d0de48b80c7e6ca87fd03398a79a676cfe5a0f25`](https://github.com/NixOS/nixpkgs/commit/d0de48b80c7e6ca87fd03398a79a676cfe5a0f25)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41094148882/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ha8pjz7jrnikch7w6d1a15yqkkxsr1xj-tartan-0.3.0-unstable-2025-11-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lqrw66phd1hlwvfzx2gbp572ap01588p-tartan-0.3.0-unstable-2025-11-09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tartan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tartan
