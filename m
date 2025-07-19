From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydroxide: 0.2.29 -> 0.2.30
Date: Sat, 19 Jul 2025 16:09:52 +0000
Message-ID: <426672.c3092431679@nixpkgs.nixlore.dev>
In-Reply-To: <426672@nixpkgs.nixlore.dev>
References: <426672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426672#issuecomment-3092431679
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426672`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16390406660

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426672-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/b7iifxvr8wlbg43w4c9p2rbwp440qpdn-hydroxide-0.2.30
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426672-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/pxy36vl3ayqx44nr29zkkj1dfpshvh96-hydroxide-0.2.30
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426672-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/3y11rns788c1js2vxcxrwj34gcv0cn36-hydroxide-0.2.30
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426672-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/ia793gl4ky95hwsqlyd5byxhxmg1jrl8-hydroxide-0.2.30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hydroxide

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hydroxide

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hydroxide

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hydroxide
