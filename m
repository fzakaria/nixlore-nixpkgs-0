From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] knot-dns: 3.5.6 -> 3.5.7
Date: Tue, 18 Aug 2026 18:19:53 +0000
Message-ID: <553957.c5332291748@nixpkgs.nixlore.dev>
In-Reply-To: <553957@nixpkgs.nixlore.dev>
References: <553957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553957#issuecomment-5332291748
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 553957`
Commit: [`2f37b74cd606891ab3eef781ef3029c59d27ce9f`](https://github.com/NixOS/nixpkgs/commit/2f37b74cd606891ab3eef781ef3029c59d27ce9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f37b74cd606891ab3eef781ef3029c59d27ce9f..pull/553957/head))
Merge: [`12b3a1f9dbd272517475b54f19b2016494132416`](https://github.com/NixOS/nixpkgs/commit/12b3a1f9dbd272517475b54f19b2016494132416)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/32166901376/attempts/1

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
### `x86_64-darwin` (sandbox = false)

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
### `aarch64-darwin` (sandbox = false)

  :x: 3 packages failed to build:

- knot-resolver-manager_6
- knot-resolver_5
- knot-resolver_6

  :white_check_mark: 4 packages built:

- knot-dns
- prometheus-knot-exporter
- python313Packages.libknot
- python314Packages.libknot
