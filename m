From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] singularity: 4.3.1 -> 4.3.2
Date: Wed, 03 Dec 2025 12:39:13 +0000
Message-ID: <467380.c3606668369@nixpkgs.nixlore.dev>
In-Reply-To: <467380@nixpkgs.nixlore.dev>
References: <467380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467380#issuecomment-3606668369
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467380 -a singularity.tests.image-hello-cowsay`
Commit: [`e8b291b3723678775ecdfbc72052667949fda6d1`](https://github.com/NixOS/nixpkgs/commit/e8b291b3723678775ecdfbc72052667949fda6d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8b291b3723678775ecdfbc72052667949fda6d1..pull/467380/head))
Merge: [`308c4619c3aa8a99e67dec0c6949f23926dfa461`](https://github.com/NixOS/nixpkgs/commit/308c4619c3aa8a99e67dec0c6949f23926dfa461)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/19893852692

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- singularity
- singularity-overriden-nixos
- singularity.tests.image-hello-cowsay
- udocker
- udocker.dist

---
### `aarch64-linux`

  :x: 1 package failed to build:

- singularity.tests.image-hello-cowsay

  :white_check_mark: 4 packages built:

- singularity
- singularity-overriden-nixos
- udocker
- udocker.dist
