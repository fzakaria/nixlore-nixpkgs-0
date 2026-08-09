From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioftp: 0.27.2 -> 0.28.0
Date: Sun, 09 Aug 2026 02:05:41 +0000
Message-ID: <550617.c5229293666@nixpkgs.nixlore.dev>
In-Reply-To: <550617@nixpkgs.nixlore.dev>
References: <550617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550617#issuecomment-5229293666
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#550617](https://github.com/NixOS/nixpkgs/pull/550617)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1426eb0`](https://github.com/Defelo/nixpkgs-review-gha/commit/1426eb0f2432c16ca2c139c349835d0584dfdcf8))

Command: `nixpkgs-review pr 550617`
Commit: [`0fa14b149bac798c1172dff57ba6fa64775821cf`](https://github.com/NixOS/nixpkgs/commit/0fa14b149bac798c1172dff57ba6fa64775821cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fa14b149bac798c1172dff57ba6fa64775821cf..pull/550617/head))
Merge: [`6c39fc940486f6cb02914492ff3ca9fae13baba1`](https://github.com/NixOS/nixpkgs/commit/6c39fc940486f6cb02914492ff3ca9fae13baba1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/31289175783/attempts/1

---
### `x86_64-linux`

  :x: 2 packages still failing to build (also failed on master):

- python313Packages.sunpy
- python314Packages.sunpy

  :white_check_mark: 4 packages built:

- bambuddy
- python313Packages.aioftp
- python314Packages.aioftp
- tests.config-nix-unit

---
### `aarch64-linux`

  :x: 2 packages still failing to build (also failed on master):

- python313Packages.sunpy
- python314Packages.sunpy

  :white_check_mark: 4 packages built:

- bambuddy
- python313Packages.aioftp
- python314Packages.aioftp
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages still failing to build (also failed on master):

- python313Packages.sunpy
- python314Packages.sunpy

  :white_check_mark: 4 packages built:

- bambuddy
- python313Packages.aioftp
- python314Packages.aioftp
- tests.config-nix-unit
