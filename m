From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.80.125 -> 1.81.131
Date: Wed, 06 Aug 2025 23:28:37 +0000
Message-ID: <431618.c3161910129@nixpkgs.nixlore.dev>
In-Reply-To: <431618@nixpkgs.nixlore.dev>
References: <431618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431618#issuecomment-3161910129
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431618`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16790965877

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431618-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/0fgzpzxrvjgh9dn7n476h0qzigzhb1rb-brave-1.81.131
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431618-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/r6phw84pvg0azb5wm9fvqw9q0j9ah20d-brave-1.81.131
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431618-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/rcvgxpqi5kmr18mw69vb5dwwslnbvgdf-brave-1.81.131
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431618-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/qz1kf1p6l2r8wxqb3mv4xzbhmf2bs4h6-brave-1.81.131
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brave

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brave

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- brave

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- brave
