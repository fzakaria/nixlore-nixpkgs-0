From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.3.2 -> 1.4.1
Date: Sun, 08 Nov 2026 15:20:56 +0000
Message-ID: <579185.c6723274634@nixpkgs.nixlore.dev>
In-Reply-To: <579185@nixpkgs.nixlore.dev>
References: <579185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579185#issuecomment-6723274634
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 579185`
Commit: [`6c55a7a73c160fc9f14fa2a60b811411509100bf`](https://github.com/NixOS/nixpkgs/commit/6c55a7a73c160fc9f14fa2a60b811411509100bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c55a7a73c160fc9f14fa2a60b811411509100bf..pull/579185/head))
Merge: [`f50c5039cbde8f6b508bca2dfd508014f9bba154`](https://github.com/NixOS/nixpkgs/commit/f50c5039cbde8f6b508bca2dfd508014f9bba154)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/42493799184/attempts/1

---
### `x86_64-linux`
:x: 6 packages failed to build:

- pyrefly
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check
- python313Packages.shacl2code
- python313Packages.spdx-python-model

---
### `aarch64-linux`
:x: 6 packages failed to build:

- pyrefly
- python313Packages.shacl2code
- python314Packages.shacl2code
- sbom-cve-check
- python313Packages.spdx-python-model
- python314Packages.spdx-python-model

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- pyrefly
- python313Packages.shacl2code
- python313Packages.spdx-python-model
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check
