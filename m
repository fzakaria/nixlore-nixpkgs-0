From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envfs: 1.3.0 -> 1.3.1
Date: Sun, 29 Nov 2026 07:37:44 +0000
Message-ID: <594895.c7252590501@nixpkgs.nixlore.dev>
In-Reply-To: <594895@nixpkgs.nixlore.dev>
References: <594895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594895#issuecomment-7252590501
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594895`
Commit: [`c5826c31325543757714ea529e1b552fb00c7581`](https://github.com/NixOS/nixpkgs/commit/c5826c31325543757714ea529e1b552fb00c7581) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5826c31325543757714ea529e1b552fb00c7581..pull/594895/head))
Merge: [`2725bd99a0bbbfe64e53e8de47a05ca38456386b`](https://github.com/NixOS/nixpkgs/commit/2725bd99a0bbbfe64e53e8de47a05ca38456386b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46238653393/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7szibzc37k1nlkzqvg2l8xbki6758wyj-envfs-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y982l7va870pj5g4gbxffi6r55jxsiyn-envfs-1.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- envfs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- envfs
