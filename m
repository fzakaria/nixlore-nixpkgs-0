From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages.bignums: propagate findlib
Date: Thu, 05 Nov 2026 21:06:33 +0000
Message-ID: <582830.c6669558141@nixpkgs.nixlore.dev>
In-Reply-To: <582830@nixpkgs.nixlore.dev>
References: <582830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582830#issuecomment-6669558141
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 582830`
Commit: [`2daa4ea4eb55266cc72323e39cbafcd922c7f49f`](https://github.com/NixOS/nixpkgs/commit/2daa4ea4eb55266cc72323e39cbafcd922c7f49f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2daa4ea4eb55266cc72323e39cbafcd922c7f49f..pull/582830/head))
Merge: [`074a0e5655506a91aa5ba0967717fc5e241688e9`](https://github.com/NixOS/nixpkgs/commit/074a0e5655506a91aa5ba0967717fc5e241688e9)

Triggered by @remix7531 (131352678)
Logs: https://github.com/remix7531/nixpkgs-review-gha/actions/runs/42106512986/attempts/1

---
### `x86_64-linux`
:white_check_mark: 10 packages built:

- rocqPackages.CoLoR
- rocqPackages.bignums
- rocqPackages.coqeal
- rocqPackages.coqprime
- rocqPackages.ConCert
- rocqPackages.math-classes
- rocqPackages.interval
- rocqPackages.mathcomp-infotheo
- rocqPackages.libvalidsdp
- rocqPackages.validsdp

---
### `aarch64-linux`
:white_check_mark: 10 packages built:

- rocqPackages.CoLoR
- rocqPackages.bignums
- rocqPackages.coqprime
- rocqPackages.coqeal
- rocqPackages.ConCert
- rocqPackages.math-classes
- rocqPackages.interval
- rocqPackages.mathcomp-infotheo
- rocqPackages.libvalidsdp
- rocqPackages.validsdp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- rocqPackages.interval
- rocqPackages.libvalidsdp
- rocqPackages.mathcomp-infotheo
- rocqPackages.validsdp
:white_check_mark: 6 packages built:

- rocqPackages.CoLoR
- rocqPackages.ConCert
- rocqPackages.bignums
- rocqPackages.coqeal
- rocqPackages.coqprime
- rocqPackages.math-classes
