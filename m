From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.4.1 -> 1.5.2
Date: Sun, 06 Dec 2026 21:36:52 +0000
Message-ID: <595980.c7465400846@nixpkgs.nixlore.dev>
In-Reply-To: <595980@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7465400846
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206213652.BegFuhuv1t3_kDO8Hix5gnPBwoWmVr7K_4j3_7V3Sno@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595980`
Commit: [`e29b6b050bad14607252f69976aea8e532cd3102`](https://github.com/NixOS/nixpkgs/commit/e29b6b050bad14607252f69976aea8e532cd3102) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e29b6b050bad14607252f69976aea8e532cd3102..pull/595980/head))
Merge: [`f1a5e309f1df8a91704f74cc5ccf6b81fb941b04`](https://github.com/NixOS/nixpkgs/commit/f1a5e309f1df8a91704f74cc5ccf6b81fb941b04)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/47696914371/attempts/1

---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- pyrefly
- python313Packages.shacl2code
- python313Packages.spdx-python-model
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- vscode-extensions.meta.pyrefly
- sbom-cve-check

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
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 7 packages built:

- pyrefly
- python313Packages.shacl2code
- python313Packages.spdx-python-model
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check
- vscode-extensions.meta.pyrefly
