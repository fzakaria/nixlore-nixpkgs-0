From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lvm: add option for adding lvresize_fs_helper to config
Date: Tue, 24 Mar 2026 14:28:15 +0000
Message-ID: <503040.c4118745241@nixpkgs.nixlore.dev>
In-Reply-To: <503040@nixpkgs.nixlore.dev>
References: <503040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503040#issuecomment-4118745241
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503040 --additional-package nixosTests.activation-bashless-image --additional-package nixosTests.activation-bashless-closure --additional-package nixosTests.activation-bashless`
Commit: `b2abc2a2fd97a73f35c39dd42f459fa553750ea8`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 5 tests built:

- nixosTests.activation-bashless
- nixosTests.activation-bashless-closure.initrd
- nixosTests.activation-bashless-closure.machine
- nixosTests.activation-bashless-closure.toplevel
- nixosTests.activation-bashless-image
