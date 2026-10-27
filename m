From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.3.2 -> 1.4.1
Date: Tue, 27 Oct 2026 03:38:29 +0000
Message-ID: <579185.c6433138003@nixpkgs.nixlore.dev>
In-Reply-To: <579185@nixpkgs.nixlore.dev>
References: <579185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579185#issuecomment-6433138003
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 579185`
Commit: [`f6bc751a82a8a9f640937b1e767efd0422fbe7b6`](https://github.com/NixOS/nixpkgs/commit/f6bc751a82a8a9f640937b1e767efd0422fbe7b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6bc751a82a8a9f640937b1e767efd0422fbe7b6..pull/579185/head))
Merge: [`c0899fbb9feb02d848782bf684e359b7238008ce`](https://github.com/NixOS/nixpkgs/commit/c0899fbb9feb02d848782bf684e359b7238008ce)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/40439155925/attempts/1

---
### `x86_64-linux`
:x: 6 packages failed to build:

- pyrefly
- python313Packages.shacl2code
- python314Packages.shacl2code
- python313Packages.spdx-python-model
- sbom-cve-check
- python314Packages.spdx-python-model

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
