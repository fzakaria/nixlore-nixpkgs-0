From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hue-cli: update json dependency
Date: Wed, 03 Dec 2025 01:23:50 +0000
Message-ID: <467337.c3604637456@nixpkgs.nixlore.dev>
In-Reply-To: <467337@nixpkgs.nixlore.dev>
References: <467337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467337#issuecomment-3604637456
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467337`
Commit: [`1ad048fee305282fc177de2bb825fb65283de0cf`](https://github.com/NixOS/nixpkgs/commit/1ad048fee305282fc177de2bb825fb65283de0cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ad048fee305282fc177de2bb825fb65283de0cf..pull/467337/head))
Merge: [`6fbf41bbc41f077c9175bd74f31ae4f232d4026f`](https://github.com/NixOS/nixpkgs/commit/6fbf41bbc41f077c9175bd74f31ae4f232d4026f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19879017253

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467337-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zrv2c44q9jnya8d310nli1lfzbkqi9hv-hue-cli-0.1.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467337-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7igg7qa976157g70rs48jx2kqrak8rx8-hue-cli-0.1.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467337-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y6clmnhc8gqrpxx4irpr7g97lkgnihvn-hue-cli-0.1.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467337-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/am7cz43jla749rzdvh4506mzmhj0rpcv-hue-cli-0.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hue-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hue-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hue-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hue-cli
