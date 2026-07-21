From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] knot-dns: 3.5.5 -> 3.5.6
Date: Tue, 21 Jul 2026 13:59:17 +0000
Message-ID: <543932.c5034959277@nixpkgs.nixlore.dev>
In-Reply-To: <543932@nixpkgs.nixlore.dev>
References: <543932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543932#issuecomment-5034959277
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 543932`
Commit: [`2eee74e790327661eff3db8450ada640d313d49a`](https://github.com/NixOS/nixpkgs/commit/2eee74e790327661eff3db8450ada640d313d49a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2eee74e790327661eff3db8450ada640d313d49a..pull/543932/head))
Merge: [`fc0a2c41953c5030880ca2b0c17aa593ae66cc44`](https://github.com/NixOS/nixpkgs/commit/fc0a2c41953c5030880ca2b0c17aa593ae66cc44)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/29835114508/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- knot-dns
- knot-resolver-manager_6
- knot-resolver_5
- knot-resolver_6
- prometheus-knot-exporter
- python313Packages.libknot
- python314Packages.libknot

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- knot-dns
- knot-resolver-manager_6
- knot-resolver_5
- knot-resolver_6
- prometheus-knot-exporter
- python313Packages.libknot
- python314Packages.libknot

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- knot-resolver-manager_6
- knot-resolver_5
- knot-resolver_6

  :white_check_mark: 4 packages built:

- knot-dns
- prometheus-knot-exporter
- python313Packages.libknot
- python314Packages.libknot

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- knot-resolver-manager_6
- knot-resolver_5
- knot-resolver_6

  :white_check_mark: 4 packages built:

- knot-dns
- prometheus-knot-exporter
- python313Packages.libknot
- python314Packages.libknot
