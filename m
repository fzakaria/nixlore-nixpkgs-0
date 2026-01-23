From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: soup-init: Use libdl instead of gmodule in `soup2_is_loaded`
Date: Fri, 23 Jan 2026 21:37:31 +0000
Message-ID: <468891.c3792574584@nixpkgs.nixlore.dev>
In-Reply-To: <468891@nixpkgs.nixlore.dev>
References: <468891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468891#issuecomment-3792574584
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468891 -p libsoup_3`
Commit: [`f8dcea1c811458703954317042d856cd04bb536b`](https://github.com/NixOS/nixpkgs/commit/f8dcea1c811458703954317042d856cd04bb536b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8dcea1c811458703954317042d856cd04bb536b..pull/468891/head))
Merge: [`182c430de860571fb99e151fac4c1cd9e0c53c86`](https://github.com/NixOS/nixpkgs/commit/182c430de860571fb99e151fac4c1cd9e0c53c86)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21296418842

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- libsoup_3
- libsoup_3.debug (libsoup_3.debug.debug, libsoup_3.debug.dev, libsoup_3.debug.devdoc)
- libsoup_3.dev (libsoup_3.dev.debug, libsoup_3.dev.dev, libsoup_3.dev.devdoc)
- libsoup_3.devdoc (libsoup_3.devdoc.debug, libsoup_3.devdoc.dev, libsoup_3.devdoc.devdoc)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- libsoup_3
- libsoup_3.debug (libsoup_3.debug.debug, libsoup_3.debug.dev, libsoup_3.debug.devdoc)
- libsoup_3.dev (libsoup_3.dev.debug, libsoup_3.dev.dev, libsoup_3.dev.devdoc)
- libsoup_3.devdoc (libsoup_3.devdoc.debug, libsoup_3.devdoc.dev, libsoup_3.devdoc.devdoc)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- libsoup_3
- libsoup_3.dev (libsoup_3.dev.dev, libsoup_3.dev.devdoc)
- libsoup_3.devdoc (libsoup_3.devdoc.dev, libsoup_3.devdoc.devdoc)

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- libsoup_3
- libsoup_3.dev (libsoup_3.dev.dev, libsoup_3.dev.devdoc)
- libsoup_3.devdoc (libsoup_3.devdoc.dev, libsoup_3.devdoc.devdoc)
