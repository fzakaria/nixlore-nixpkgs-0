From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nixos/lxcfs: fuse -> fuse3
Date: Tue, 02 Jun 2026 13:33:02 +0000
Message-ID: <526916.c4602893877@nixpkgs.nixlore.dev>
In-Reply-To: <526916@nixpkgs.nixlore.dev>
References: <526916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526916#issuecomment-4602893877
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526916 --additional-package nixosTests.incus.container --additional-package nixosTests.incus-lts.container`
Commit: `787fbc7da1f55f92ffaec5cd0d49a1adadeb5bfd`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.incus-lts.container
- nixosTests.incus.container
