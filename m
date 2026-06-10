From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.demjson3: migrate to pyproject, enable __structuredAttrs, use finalAttrs, use pytestCheckHook
Date: Wed, 10 Jun 2026 13:42:39 +0000
Message-ID: <530366.c4670872845@nixpkgs.nixlore.dev>
In-Reply-To: <530366@nixpkgs.nixlore.dev>
References: <530366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530366#issuecomment-4670872845
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`04076f7`](https://github.com/Defelo/nixpkgs-review-gha/commit/04076f7df04b66831d730e9cb4f24e1664b6cb76))

Command: `nixpkgs-review pr 530366`
Commit: [`43281640444498baa127b47ea337776fa2a7d12e`](https://github.com/NixOS/nixpkgs/commit/43281640444498baa127b47ea337776fa2a7d12e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43281640444498baa127b47ea337776fa2a7d12e..pull/530366/head))
Merge: [`499305dc493d8500e5a40e321a94af1a4f5147fa`](https://github.com/NixOS/nixpkgs/commit/499305dc493d8500e5a40e321a94af1a4f5147fa)

Logs: https://github.com/Ambossmann/nixpkgs-review-gha/actions/runs/27279893704

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.bandcamp-api
- python313Packages.demjson3
- python313Packages.pysyncthru
- python314Packages.bandcamp-api
- python314Packages.demjson3
- python314Packages.pysyncthru
- tests.home-assistant-components.syncthru

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.bandcamp-api
- python313Packages.demjson3
- python313Packages.pysyncthru
- python314Packages.bandcamp-api
- python314Packages.demjson3
- python314Packages.pysyncthru
- tests.home-assistant-components.syncthru

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.pysyncthru
- python314Packages.pysyncthru

  :white_check_mark: 4 packages built:

- python313Packages.bandcamp-api
- python313Packages.demjson3
- python314Packages.bandcamp-api
- python314Packages.demjson3
