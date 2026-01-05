From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tuf: allow build with current hatchling
Date: Mon, 05 Jan 2026 01:23:52 +0000
Message-ID: <476919.c3708649223@nixpkgs.nixlore.dev>
In-Reply-To: <476919@nixpkgs.nixlore.dev>
References: <476919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476919#issuecomment-3708649223
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476919`
Commit: `be2a4ec4350fa35e8d71cbdc895fca94eb8afc3d`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore.dist

  :white_check_mark: 12 packages built:

- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.tuf
- python313Packages.tuf.dist
- python314Packages.tuf
- python314Packages.tuf.dist
