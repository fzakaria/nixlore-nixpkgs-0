From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.victoriametrics-logs-datasource: 0.22.4 -> 0.23.2
Date: Mon, 22 Dec 2025 21:13:56 +0000
Message-ID: <473166.c3684199012@nixpkgs.nixlore.dev>
In-Reply-To: <473166@nixpkgs.nixlore.dev>
References: <473166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473166#issuecomment-3684199012
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473166`
Commit: [`23c811cbd57ed03ee2c7b6b4233b368c1cb2e91e`](https://github.com/NixOS/nixpkgs/commit/23c811cbd57ed03ee2c7b6b4233b368c1cb2e91e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23c811cbd57ed03ee2c7b6b4233b368c1cb2e91e..pull/473166/head))
Merge: [`32fecf756283b55559ca7581c6ace344feb73b97`](https://github.com/NixOS/nixpkgs/commit/32fecf756283b55559ca7581c6ace344feb73b97)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20443933562

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473166-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/skd99n38ipzri8g97ylfj0i590n5g2hw-victoriametrics-logs-datasource-0.23.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473166-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lqj1shj43xhi404x5l8rly57sm8m4kpj-victoriametrics-logs-datasource-0.23.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473166-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qni77iax7vw7sc2d1g3qcyf3rf65gpnk-victoriametrics-logs-datasource-0.23.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473166-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3x576zy2g26n26n77kwazpl5ppfqvx2g-victoriametrics-logs-datasource-0.23.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.victoriametrics-logs-datasource

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.victoriametrics-logs-datasource

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.victoriametrics-logs-datasource

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.victoriametrics-logs-datasource
