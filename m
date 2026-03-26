From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netifd: unstable-2023-11-27 -> 0-unstable-2026-02-26
Date: Thu, 26 Mar 2026 22:19:37 +0000
Message-ID: <501833.c4138696464@nixpkgs.nixlore.dev>
In-Reply-To: <501833@nixpkgs.nixlore.dev>
References: <501833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501833#issuecomment-4138696464
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501833`
Commit: [`9c031c582bbd7064f23650deb8f02bf8a84e6221`](https://github.com/NixOS/nixpkgs/commit/9c031c582bbd7064f23650deb8f02bf8a84e6221) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c031c582bbd7064f23650deb8f02bf8a84e6221..pull/501833/head))
Merge: [`f6228dd17c8b2dd1f2e3ff7b5729be6d04552515`](https://github.com/NixOS/nixpkgs/commit/f6228dd17c8b2dd1f2e3ff7b5729be6d04552515)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23620776661

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501833-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kd7mazsicixnpyp6lv14hdkz9ljn0ra3-netifd-0-unstable-2026-02-26
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501833-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n9x921cxnaryak9gj8z7pcm29mswrw4h-netifd-0-unstable-2026-02-26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netifd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netifd
