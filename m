From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.4.1 -> 1.5.2
Date: Wed, 02 Dec 2026 07:16:49 +0000
Message-ID: <595980.c7337991057@nixpkgs.nixlore.dev>
In-Reply-To: <595980@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7337991057
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202071649.dY5nZU_PX87x8ZBFA4E83qctHDKSyyhQRyxdPtLVKsE@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 595980`
Commit: [`e29b6b050bad14607252f69976aea8e532cd3102`](https://github.com/NixOS/nixpkgs/commit/e29b6b050bad14607252f69976aea8e532cd3102) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e29b6b050bad14607252f69976aea8e532cd3102..pull/595980/head))
Merge: [`1b36caffbb9c3ba3d99e8b5eab2bd5abcf5b78e5`](https://github.com/NixOS/nixpkgs/commit/1b36caffbb9c3ba3d99e8b5eab2bd5abcf5b78e5)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/46821260698/attempts/1

---
### `x86_64-linux`
:white_check_mark: 7 packages built:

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
- python313Packages.shacl2code
- python314Packages.shacl2code
- python313Packages.spdx-python-model
- vscode-extensions.meta.pyrefly
- sbom-cve-check
- python314Packages.spdx-python-model

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 7 packages built:

- pyrefly
- python313Packages.shacl2code
- python313Packages.spdx-python-model
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check
- vscode-extensions.meta.pyrefly
