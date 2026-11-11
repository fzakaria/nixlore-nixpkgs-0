From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c-blosc2: skip tests with zfp override
Date: Wed, 11 Nov 2026 12:35:21 +0000
Message-ID: <586685.c6795962124@nixpkgs.nixlore.dev>
In-Reply-To: <586685@nixpkgs.nixlore.dev>
References: <586685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586685#issuecomment-6795962124
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e9e0d4e`](https://github.com/Defelo/nixpkgs-review-gha/commit/e9e0d4ed67929fb223fc0f71f06b73495e6ea4d1))

Command: `nixpkgs-review pr 586685`
Commit: [`3c8badd402b373c5a0c0e68601dd0b1c12c729c7`](https://github.com/NixOS/nixpkgs/commit/3c8badd402b373c5a0c0e68601dd0b1c12c729c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c8badd402b373c5a0c0e68601dd0b1c12c729c7..pull/586685/head))
Merge: [`e5c214c15669d555b66223715b2ac808904c11d3`](https://github.com/NixOS/nixpkgs/commit/e5c214c15669d555b66223715b2ac808904c11d3)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/43018736959/attempts/1

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.nexusformat
- python314Packages.nexusformat

  :white_check_mark: 5 packages built:

- python313Packages.fabio
- python313Packages.hdf5plugin
- python314Packages.fabio
- python314Packages.hdf5plugin
- silx

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.nexusformat
- python314Packages.nexusformat

  :white_check_mark: 5 packages built:

- python313Packages.fabio
- python313Packages.hdf5plugin
- python314Packages.fabio
- python314Packages.hdf5plugin
- silx

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.nexusformat
- python314Packages.nexusformat

  :white_check_mark: 5 packages built:

- python313Packages.fabio
- python313Packages.hdf5plugin
- python314Packages.fabio
- python314Packages.hdf5plugin
- silx
