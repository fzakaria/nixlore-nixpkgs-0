From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subfont: 7.2.1 -> 7.2.3
Date: Fri, 15 May 2026 01:26:50 +0000
Message-ID: <520277.c4456072447@nixpkgs.nixlore.dev>
In-Reply-To: <520277@nixpkgs.nixlore.dev>
References: <520277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520277#issuecomment-4456072447
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520277`
Commit: [`5a9ac01eb464d66ffde038a2dac21a85f98a027f`](https://github.com/NixOS/nixpkgs/commit/5a9ac01eb464d66ffde038a2dac21a85f98a027f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a9ac01eb464d66ffde038a2dac21a85f98a027f..pull/520277/head))
Merge: [`55479aa8d294c925840550f4e43a6422ab16fa69`](https://github.com/NixOS/nixpkgs/commit/55479aa8d294c925840550f4e43a6422ab16fa69)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25894944655

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520277-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f21galm6xq7a4qfgmi18ivnm6wyva40m-subfont-7.2.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520277-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/liwf2zpqq6ch9lqcckyw6alx81ni3czd-subfont-7.2.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520277-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0xcbi9grjn7wjv9fgk9kc6lgmckr8mjp-subfont-7.2.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520277-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ylyaiy2cllm1cnslsw8r0ryraya5yvr6-subfont-7.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- subfont

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- subfont

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- subfont

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- subfont
