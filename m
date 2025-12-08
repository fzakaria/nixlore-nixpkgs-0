From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] rke2: update all packages
Date: Mon, 08 Dec 2025 02:59:56 +0000
Message-ID: <468795.r3549943251@nixpkgs.nixlore.dev>
In-Reply-To: <468795@nixpkgs.nixlore.dev>
References: <468795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468795#pullrequestreview-3549943251
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468795 --additional-package nixosTests.rke2.singleNode --additional-package nixosTests.rke2.multiNode`
Commit: `a30b570ec1487ae6f1d620c6a6a212f889487daf`

---
### `x86_64-linux`

  :white_check_mark: 8 tests built:

- nixosTests.rke2.multiNode.rke2 (nixosTests.rke2.multiNode.rke2_1_33, nixosTests.rke2.multiNode.rke2_stable)
- nixosTests.rke2.multiNode.rke2_1_31
- nixosTests.rke2.multiNode.rke2_1_32
- nixosTests.rke2.multiNode.rke2_1_34 (nixosTests.rke2.multiNode.rke2_latest)
- nixosTests.rke2.singleNode.rke2 (nixosTests.rke2.singleNode.rke2_1_33, nixosTests.rke2.singleNode.rke2_stable)
- nixosTests.rke2.singleNode.rke2_1_31
- nixosTests.rke2.singleNode.rke2_1_32
- nixosTests.rke2.singleNode.rke2_1_34 (nixosTests.rke2.singleNode.rke2_latest)

  :white_check_mark: 4 packages built:

- rke2 (rke2_1_33, rke2_stable)
- rke2_1_31
- rke2_1_32
- rke2_1_34 (rke2_latest)

Reviewed-by: maevii <maevii@users.noreply.github.com>
