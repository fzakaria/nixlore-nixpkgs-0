From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] rke2: update all packages
Date: Tue, 15 Sep 2026 22:27:51 +0000
Message-ID: <563729.c5688943184@nixpkgs.nixlore.dev>
In-Reply-To: <563729@nixpkgs.nixlore.dev>
References: <563729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563729#issuecomment-5688943184
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563729 --additional-package nixosTests.rke2.all`
Commit: `09578dbf2e57558ed2b4cff9766e2496e5753f5b`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- nixosTests.rke2.all.auto-deploy-rke2_1_33
- nixosTests.rke2.all.configuration-rke2_1_33
- nixosTests.rke2.all.etcd-rke2_1_33
- nixosTests.rke2.all.multi-node-rke2_1_33
- nixosTests.rke2.all.single-node-rke2_1_33
- rke2_1_33

  :white_check_mark: 10 tests built:

- nixosTests.rke2.all.auto-deploy-rke2_1_34
- nixosTests.rke2.all.auto-deploy-rke2_1_35
- nixosTests.rke2.all.configuration-rke2_1_34
- nixosTests.rke2.all.configuration-rke2_1_35
- nixosTests.rke2.all.etcd-rke2_1_34
- nixosTests.rke2.all.etcd-rke2_1_35
- nixosTests.rke2.all.multi-node-rke2_1_34
- nixosTests.rke2.all.multi-node-rke2_1_35
- nixosTests.rke2.all.single-node-rke2_1_34
- nixosTests.rke2.all.single-node-rke2_1_35

  :white_check_mark: 2 packages built:

- rke2 (rke2_1_34, rke2_stable)
- rke2_1_35 (rke2_latest)
