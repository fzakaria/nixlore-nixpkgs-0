From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.4.1 -> 1.4.2
Date: Fri, 31 Oct 2025 20:12:17 +0000
Message-ID: <457337.c3474737268@nixpkgs.nixlore.dev>
In-Reply-To: <457337@nixpkgs.nixlore.dev>
References: <457337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457337#issuecomment-3474737268
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457337`
Commit: [`4db28e06a179bcdc5231f57a5ea24038f7992c5b`](https://github.com/NixOS/nixpkgs/commit/4db28e06a179bcdc5231f57a5ea24038f7992c5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4db28e06a179bcdc5231f57a5ea24038f7992c5b..pull/457337/head))
Merge: [`001a6a85d0dd2f6dd880453ccc23c2fdba7319f8`](https://github.com/NixOS/nixpkgs/commit/001a6a85d0dd2f6dd880453ccc23c2fdba7319f8)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18983656557

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- borgbackup
- borgbackup.dist
- borgbackup.doc
- borgbackup.man
- borgmatic
- borgmatic.dist
- emborg (python313Packages.emborg)
- emborg.dist (python313Packages.emborg.dist)
- pika-backup
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist
- python312Packages.emborg
- python312Packages.emborg.dist
- vorta
- vorta.dist
- weblate
- weblate.dist
- weblate.static

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- borgbackup
- borgbackup.dist
- borgbackup.doc
- borgbackup.man
- borgmatic
- borgmatic.dist
- emborg (python313Packages.emborg)
- emborg.dist (python313Packages.emborg.dist)
- pika-backup
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist
- python312Packages.emborg
- python312Packages.emborg.dist
- vorta
- vorta.dist
- weblate
- weblate.dist
- weblate.static

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- borgmatic
- borgmatic.dist
- emborg (python313Packages.emborg)
- emborg.dist (python313Packages.emborg.dist)
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist
- python312Packages.emborg
- python312Packages.emborg.dist

  :white_check_mark: 4 packages built:

- borgbackup
- borgbackup.dist
- borgbackup.doc
- borgbackup.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- borgmatic
- borgmatic.dist
- emborg (python313Packages.emborg)
- emborg.dist (python313Packages.emborg.dist)
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist
- python312Packages.emborg
- python312Packages.emborg.dist

  :white_check_mark: 4 packages built:

- borgbackup
- borgbackup.dist
- borgbackup.doc
- borgbackup.man
