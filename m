From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumo: 1.25.0 -> 1.26.0
Date: Mon, 09 Feb 2026 07:31:38 +0000
Message-ID: <485196.c3869844293@nixpkgs.nixlore.dev>
In-Reply-To: <485196@nixpkgs.nixlore.dev>
References: <485196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485196#issuecomment-3869844293
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485196`
Commit: [`eed1b8fdc4d2cebee7f9e2251a928f3436a5ed94`](https://github.com/NixOS/nixpkgs/commit/eed1b8fdc4d2cebee7f9e2251a928f3436a5ed94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eed1b8fdc4d2cebee7f9e2251a928f3436a5ed94..pull/485196/head))
Merge: [`39d62c88046195ef1a3d79045078bd723fdde028`](https://github.com/NixOS/nixpkgs/commit/39d62c88046195ef1a3d79045078bd723fdde028)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/21815436571

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485196-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/f5hqbnivg1mnbinrr9bn1d9q4v6frwg2-sumo-1.26.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485196-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/a5n4rmsbpnsapn04pnr340ad24f03gq1-sumo-1.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sumo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sumo

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
