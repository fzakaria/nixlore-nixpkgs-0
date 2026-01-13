From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/tests/rancher: merge auto deploy and configuration tests
Date: Tue, 13 Jan 2026 14:56:16 +0000
Message-ID: <479518.r3656261251@nixpkgs.nixlore.dev>
In-Reply-To: <479518@nixpkgs.nixlore.dev>
References: <479518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479518#pullrequestreview-3656261251
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479518 --additional-package nixosTests.k3s.all --additional-package nixosTests.rke2.all`
Commit: `e18fdc7e02289e1eb965a2615d36207537cefa7a`

---
### `x86_64-linux`

  :white_check_mark: 40 tests built:

- nixosTests.k3s.all.auto-deploy-k3s_1_31
- nixosTests.k3s.all.auto-deploy-k3s_1_32
- nixosTests.k3s.all.auto-deploy-k3s_1_33
- nixosTests.k3s.all.auto-deploy-k3s_1_34
- nixosTests.k3s.all.configuration-k3s_1_31
- nixosTests.k3s.all.configuration-k3s_1_32
- nixosTests.k3s.all.configuration-k3s_1_33
- nixosTests.k3s.all.configuration-k3s_1_34
- nixosTests.k3s.all.etcd-k3s_1_31
- nixosTests.k3s.all.etcd-k3s_1_32
- nixosTests.k3s.all.etcd-k3s_1_33
- nixosTests.k3s.all.etcd-k3s_1_34
- nixosTests.k3s.all.multi-node-k3s_1_31
- nixosTests.k3s.all.multi-node-k3s_1_32
- nixosTests.k3s.all.multi-node-k3s_1_33
- nixosTests.k3s.all.multi-node-k3s_1_34
- nixosTests.k3s.all.single-node-k3s_1_31
- nixosTests.k3s.all.single-node-k3s_1_32
- nixosTests.k3s.all.single-node-k3s_1_33
- nixosTests.k3s.all.single-node-k3s_1_34
- nixosTests.rke2.all.auto-deploy-rke2_1_31
- nixosTests.rke2.all.auto-deploy-rke2_1_32
- nixosTests.rke2.all.auto-deploy-rke2_1_33
- nixosTests.rke2.all.auto-deploy-rke2_1_34
- nixosTests.rke2.all.configuration-rke2_1_31
- nixosTests.rke2.all.configuration-rke2_1_32
- nixosTests.rke2.all.configuration-rke2_1_33
- nixosTests.rke2.all.configuration-rke2_1_34
- nixosTests.rke2.all.etcd-rke2_1_31
- nixosTests.rke2.all.etcd-rke2_1_32
- nixosTests.rke2.all.etcd-rke2_1_33
- nixosTests.rke2.all.etcd-rke2_1_34
- nixosTests.rke2.all.multi-node-rke2_1_31
- nixosTests.rke2.all.multi-node-rke2_1_32
- nixosTests.rke2.all.multi-node-rke2_1_33
- nixosTests.rke2.all.multi-node-rke2_1_34
- nixosTests.rke2.all.single-node-rke2_1_31
- nixosTests.rke2.all.single-node-rke2_1_32
- nixosTests.rke2.all.single-node-rke2_1_33
- nixosTests.rke2.all.single-node-rke2_1_34

  :white_check_mark: 1 package built:

- nixpkgs-manual

Reviewed-by: maevii <maevii@users.noreply.github.com>
