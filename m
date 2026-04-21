From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfr: 0.9.6 -> 0.9.9
Date: Tue, 21 Apr 2026 12:52:05 +0000
Message-ID: <512079.c4288663746@nixpkgs.nixlore.dev>
In-Reply-To: <512079@nixpkgs.nixlore.dev>
References: <512079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512079#issuecomment-4288663746
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512079`
Commit: [`ef473a5248fe2d152842c4735ef4f8838e62239f`](https://github.com/NixOS/nixpkgs/commit/ef473a5248fe2d152842c4735ef4f8838e62239f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef473a5248fe2d152842c4735ef4f8838e62239f..pull/512079/head))
Merge: [`6df2bffa78eabab141dfcee9b709e5013ac8d2fc`](https://github.com/NixOS/nixpkgs/commit/6df2bffa78eabab141dfcee9b709e5013ac8d2fc)

Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/24722923701

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512079-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/7ldkdla64x19gvwzjml11xr8whygmh60-xfr-0.9.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512079-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/bg2gfi96f79b30snx43kyla1jai73xic-xfr-0.9.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xfr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xfr
