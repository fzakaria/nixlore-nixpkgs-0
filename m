From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethersync: init at 0.6.0
Date: Sun, 20 Jul 2025 23:25:24 +0000
Message-ID: <425651.c3094857517@nixpkgs.nixlore.dev>
In-Reply-To: <425651@nixpkgs.nixlore.dev>
References: <425651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425651#issuecomment-3094857517
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425651`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16405255104

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-425651-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5bfqvwgfh5wf3pbwbs6s19hnrpv74nza-ethersync-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-425651-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/w9vxgz59v4zj5gr3a2x9sga7f5g2c98z-ethersync-0.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-425651-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/f4saxlb9dwwhiq5bpdrfadznpc9b68dv-ethersync-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-425651-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/9pqmgd1i9z3ny5s7qas4i9s7381nk6rn-ethersync-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ethersync

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ethersync

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ethersync

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ethersync
