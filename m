From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: build with cmake
Date: Wed, 26 Aug 2026 22:39:54 +0000
Message-ID: <556732.c5431937973@nixpkgs.nixlore.dev>
In-Reply-To: <556732@nixpkgs.nixlore.dev>
References: <556732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556732#issuecomment-5431937973
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 556732 -a pkgsStatic.libpqxx -a nixosTests.hydra -a pkgsCross.aarch64-multiplatform.libpqxx -a pkgsCross.x86_64-freebsd.libpqxx`
Commit: [`3d4232b4215c744d5cffbefea13ce82ace4e693d`](https://github.com/NixOS/nixpkgs/commit/3d4232b4215c744d5cffbefea13ce82ace4e693d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d4232b4215c744d5cffbefea13ce82ace4e693d..pull/556732/head))
Merge: [`51e8b87ea19a374f9bd0207eb75b87ff1dac9dfb`](https://github.com/NixOS/nixpkgs/commit/51e8b87ea19a374f9bd0207eb75b87ff1dac9dfb)

Triggered by @quantenzitrone (74491719)
Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/33014198004/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- pkgsStatic.libpqxx
:white_check_mark: 1 test built:

- nixosTests.hydra
:white_check_mark: 4 packages built:

- hydra
- libpqxx
- pkgsCross.aarch64-multiplatform.libpqxx
- pkgsCross.x86_64-freebsd.libpqxx
