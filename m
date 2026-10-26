From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.3.2 -> 1.4.1
Date: Mon, 26 Oct 2026 11:47:45 +0000
Message-ID: <579185.c6415245702@nixpkgs.nixlore.dev>
In-Reply-To: <579185@nixpkgs.nixlore.dev>
References: <579185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579185#issuecomment-6415245702
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 579185`
Commit: [`1575bc95ba98213f56b68308df92c2b6939d54b1`](https://github.com/NixOS/nixpkgs/commit/1575bc95ba98213f56b68308df92c2b6939d54b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1575bc95ba98213f56b68308df92c2b6939d54b1..pull/579185/head))
Merge: [`c6ca2df56447d3f8625a394eac2de0746d8fa21c`](https://github.com/NixOS/nixpkgs/commit/c6ca2df56447d3f8625a394eac2de0746d8fa21c)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/40316478784/attempts/1

---
### `x86_64-linux`
:x: 6 packages failed to build:

- pyrefly
- python313Packages.shacl2code
- python314Packages.shacl2code
- sbom-cve-check
- python314Packages.spdx-python-model
- python313Packages.spdx-python-model

---
### `aarch64-linux`
:x: 6 packages failed to build:

- pyrefly
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check
- python313Packages.shacl2code
- python313Packages.spdx-python-model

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
