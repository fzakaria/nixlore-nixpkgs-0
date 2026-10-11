From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unar: add setupHook; space-cadet-pinball: use unar to extract assets, minor clean up
Date: Sun, 11 Oct 2026 00:32:43 +0000
Message-ID: <572629.c6103790178@nixpkgs.nixlore.dev>
In-Reply-To: <572629@nixpkgs.nixlore.dev>
References: <572629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572629#issuecomment-6103790178
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 572629`
Commit: [`4f8014ed556bec3fc23b3c093b65664acf8dc00e`](https://github.com/NixOS/nixpkgs/commit/4f8014ed556bec3fc23b3c093b65664acf8dc00e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f8014ed556bec3fc23b3c093b65664acf8dc00e..pull/572629/head))
Merge: [`efc2822f76cf978716cf14de29920bc8322f0097`](https://github.com/NixOS/nixpkgs/commit/efc2822f76cf978716cf14de29920bc8322f0097)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/38093226336/attempts/1

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- datalad-gooey (python314Packages.datalad-gooey)
- portmod
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python314Packages.datalad-next

  :white_check_mark: 21 packages built:

- bookworm
- bazarr
- crosspatch
- datalad
- fastflix
- patool (python314Packages.patool)
- python313Packages.datalad
- python313Packages.heudiconv
- python313Packages.patool
- python313Packages.pyunpack
- python313Packages.reusables
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.pyunpack
- python314Packages.reusables
- unar
- unblob
- unrar-wrapper
- xarchiver
- bottles-unwrapped
- bottles

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- datalad-gooey (python314Packages.datalad-gooey)
- portmod
- python313Packages.datalad-gooey
- python314Packages.datalad-next
- python313Packages.datalad-next

  :white_check_mark: 19 packages built:

- bookworm
- datalad
- bazarr
- fastflix
- patool (python314Packages.patool)
- crosspatch
- python313Packages.datalad
- python313Packages.patool
- python313Packages.pyunpack
- python313Packages.reusables
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.pyunpack
- python314Packages.reusables
- unar
- python313Packages.heudiconv
- unrar-wrapper
- xarchiver
- unblob

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- datalad-gooey (python314Packages.datalad-gooey)
- python313Packages.datalad
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python313Packages.heudiconv
- python314Packages.datalad
- python314Packages.datalad-next
- python314Packages.heudiconv

  :white_check_mark: 12 packages built:

- bazarr
- datalad
- patool (python314Packages.patool)
- python313Packages.patool
- python313Packages.pyunpack
- python313Packages.reusables
- python314Packages.pyunpack
- python314Packages.reusables
- unar
- unblob
- unrar-wrapper
- xarchiver
