From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nfcpy: enable darwin support
Date: Tue, 17 Nov 2026 08:44:19 +0000
Message-ID: <589226.c6943153657@nixpkgs.nixlore.dev>
In-Reply-To: <589226@nixpkgs.nixlore.dev>
References: <589226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589226#issuecomment-6943153657
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 589226`
Commit: [`0457b9467cb7c2ab732e8e03134a2c6c1a72a880`](https://github.com/NixOS/nixpkgs/commit/0457b9467cb7c2ab732e8e03134a2c6c1a72a880) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0457b9467cb7c2ab732e8e03134a2c6c1a72a880..pull/589226/head))
Merge: [`1a7a9456fe8dc8cbb89e115228c6096ae64a5904`](https://github.com/NixOS/nixpkgs/commit/1a7a9456fe8dc8cbb89e115228c6096ae64a5904)

Triggered by @fabaff (116184)
Logs: https://github.com/fabaff/nixpkgs-review-gha/actions/runs/44048451447/attempts/1

---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- python313Packages.nfcpy
- python314Packages.nfcpy
- python313Packages.ledgerblue
- python314Packages.ledgerblue

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- python313Packages.nfcpy
- python314Packages.nfcpy
- python314Packages.ledgerblue
- python313Packages.ledgerblue

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- python313Packages.ledgerblue
- python314Packages.ledgerblue
- python314Packages.nfcpy
:white_check_mark: 1 package built:

- python313Packages.nfcpy
