From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.base64io: fix test_base64io_decode_readlines test
Date: Wed, 23 Sep 2026 15:35:13 +0000
Message-ID: <566228.c5797780853@nixpkgs.nixlore.dev>
In-Reply-To: <566228@nixpkgs.nixlore.dev>
References: <566228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566228#issuecomment-5797780853
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 566228`
Commit: [`69e38791469be02258a3de454f82a77d5c800e2e`](https://github.com/NixOS/nixpkgs/commit/69e38791469be02258a3de454f82a77d5c800e2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69e38791469be02258a3de454f82a77d5c800e2e..pull/566228/head))
Merge: [`26640dfde8f33a4ba4b2cddba54d2a0f7b230b78`](https://github.com/NixOS/nixpkgs/commit/26640dfde8f33a4ba4b2cddba54d2a0f7b230b78)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/35882162790/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- aws-encryption-sdk-cli

  :white_check_mark: 2 packages built:

- python314Packages.base64io
- python313Packages.base64io

---
### `aarch64-linux`

  :x: 1 package failed to build:

- aws-encryption-sdk-cli

  :white_check_mark: 2 packages built:

- python313Packages.base64io
- python314Packages.base64io

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- aws-encryption-sdk-cli

  :white_check_mark: 2 packages built:

- python313Packages.base64io
- python314Packages.base64io
