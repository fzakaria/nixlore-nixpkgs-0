From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.4.1 -> 1.5.2
Date: Wed, 02 Dec 2026 02:04:03 +0000
Message-ID: <595980.c7332426243@nixpkgs.nixlore.dev>
In-Reply-To: <595980@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7332426243
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202020403.A4O5ZUwhuWR8g-qsr9ZHbVJpfF9OE1aWBNBoCDaUTd8@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 595980`
Commit: [`91995c647d452ef8345c8426fd7080f20280e70b`](https://github.com/NixOS/nixpkgs/commit/91995c647d452ef8345c8426fd7080f20280e70b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91995c647d452ef8345c8426fd7080f20280e70b..pull/595980/head))
Merge: [`ec40e75ea927ead3617ad4dbbf9f65f6f9a38400`](https://github.com/NixOS/nixpkgs/commit/ec40e75ea927ead3617ad4dbbf9f65f6f9a38400)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/46791322577/attempts/1

---
### `x86_64-linux`
:x: 7 packages failed to build:

- pyrefly
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check
- vscode-extensions.meta.pyrefly
- python313Packages.shacl2code
- python313Packages.spdx-python-model

---
### `aarch64-linux`
:x: 7 packages failed to build:

- pyrefly
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check
- vscode-extensions.meta.pyrefly
- python313Packages.shacl2code
- python313Packages.spdx-python-model

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 7 packages failed to build:

- pyrefly
- python313Packages.shacl2code
- python313Packages.spdx-python-model
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check
- vscode-extensions.meta.pyrefly
