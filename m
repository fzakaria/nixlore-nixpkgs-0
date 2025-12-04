From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaidan: 0.13.0 -> 0.13.0-unstable-2025-12-03
Date: Thu, 04 Dec 2025 10:46:21 +0000
Message-ID: <467794.c3611466407@nixpkgs.nixlore.dev>
In-Reply-To: <467794@nixpkgs.nixlore.dev>
References: <467794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467794#issuecomment-3611466407
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467794`
Commit: [`1727f67cb81410508d798972d578d2b934a162b4`](https://github.com/NixOS/nixpkgs/commit/1727f67cb81410508d798972d578d2b934a162b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1727f67cb81410508d798972d578d2b934a162b4..pull/467794/head))
Merge: [`7f63a44a37c35412ccda035ad3952ff3cccd3c61`](https://github.com/NixOS/nixpkgs/commit/7f63a44a37c35412ccda035ad3952ff3cccd3c61)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/19925923689

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467794-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/mlfszadx4j40hhladc3i2drjaspww3py-kaidan-0.13.0-unstable-2025-12-03
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467794-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/aa86559n3k7hikckakc9nchw84lpfd8m-kaidan-0.13.0-unstable-2025-12-03
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kaidan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kaidan

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
