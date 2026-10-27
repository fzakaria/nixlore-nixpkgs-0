From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.hoomd-blue: 6.0.0 -> 7.2.1; python3Packages.hoomd-blue: add debtquity as maintainer; python3Packages.gsd: 4.2.0 -> 5.0.1; python3Packages.gsd: add debtquity as maintainer
Date: Tue, 27 Oct 2026 21:09:32 +0000
Message-ID: <579046.c6453629399@nixpkgs.nixlore.dev>
In-Reply-To: <579046@nixpkgs.nixlore.dev>
References: <579046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579046#issuecomment-6453629399
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#579046](https://github.com/NixOS/nixpkgs/pull/579046)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 579046`
Commit: [`e52b96ca6526235f435880fbbc65407a5c882550`](https://github.com/NixOS/nixpkgs/commit/e52b96ca6526235f435880fbbc65407a5c882550) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e52b96ca6526235f435880fbbc65407a5c882550..pull/579046/head))
Merge: [`4bd20df04fbe90beed80140af87bb9202f08a000`](https://github.com/NixOS/nixpkgs/commit/4bd20df04fbe90beed80140af87bb9202f08a000)

Logs: https://github.com/debtquity/nixpkgs-review-gha/actions/runs/40575846775/attempts/1

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.parsnip
- python313Packages.freud
- python314Packages.freud
- python314Packages.parsnip
- python313Packages.mdtraj
- python314Packages.mdtraj

  :white_check_mark: 4 packages built:

- python313Packages.gsd
- python313Packages.hoomd-blue
- python314Packages.gsd
- python314Packages.hoomd-blue

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.parsnip
- python313Packages.freud
- python314Packages.freud
- python314Packages.parsnip
- python314Packages.mdtraj
- python313Packages.mdtraj

  :white_check_mark: 4 packages built:

- python313Packages.gsd
- python313Packages.hoomd-blue
- python314Packages.gsd
- python314Packages.hoomd-blue

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- python313Packages.freud
- python313Packages.mdtraj
- python313Packages.parsnip
- python314Packages.freud
- python314Packages.mdtraj
- python314Packages.parsnip

  :white_check_mark: 4 packages built:

- python313Packages.gsd
- python313Packages.hoomd-blue
- python314Packages.gsd
- python314Packages.hoomd-blue
