From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] verilator: 5.052 -> 5.054
Date: Fri, 13 Nov 2026 07:53:44 +0000
Message-ID: <587534.c6847353961@nixpkgs.nixlore.dev>
In-Reply-To: <587534@nixpkgs.nixlore.dev>
References: <587534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587534#issuecomment-6847353961
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 587534`
Commit: [`887a13673e0d31c66635f788e8d0578ebb6974fb`](https://github.com/NixOS/nixpkgs/commit/887a13673e0d31c66635f788e8d0578ebb6974fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/887a13673e0d31c66635f788e8d0578ebb6974fb..pull/587534/head))
Merge: [`154202f6a4806edb6ba86094c4b18f4d99fe5da6`](https://github.com/NixOS/nixpkgs/commit/154202f6a4806edb6ba86094c4b18f4d99fe5da6)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/43381242265/attempts/1

---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- fusesoc
- hal-hardware-analyzer
- verilator
- veridian
- librelane

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- hal-hardware-analyzer
- fusesoc
- verilator
- veridian
- librelane

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- fusesoc
- hal-hardware-analyzer
- librelane
- verilator
