From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/rancher: merge auto deploy and configuration tests
Date: Fri, 09 Jan 2026 19:48:44 +0000
Message-ID: <476577.r3645358516@nixpkgs.nixlore.dev>
In-Reply-To: <476577@nixpkgs.nixlore.dev>
References: <476577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476577#pullrequestreview-3645358516
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476577 --additional-package nixosTests.rke2.all --additional-package nixosTests.k3s.all`
Commit: `3b4472e73c9e338a49f0c9f05a87c45831873361`

---
### `x86_64-linux`

  :white_check_mark: 30 tests built:

- nixosTests.k3s.all.auto-deploy-k3s_1_32
- nixosTests.k3s.all.auto-deploy-k3s_1_33
- nixosTests.k3s.all.auto-deploy-k3s_1_34
- nixosTests.k3s.all.configuration-k3s_1_32
- nixosTests.k3s.all.configuration-k3s_1_33
- nixosTests.k3s.all.configuration-k3s_1_34
- nixosTests.k3s.all.etcd-k3s_1_32
- nixosTests.k3s.all.etcd-k3s_1_33
- nixosTests.k3s.all.etcd-k3s_1_34
- nixosTests.k3s.all.multi-node-k3s_1_32
- nixosTests.k3s.all.multi-node-k3s_1_33
- nixosTests.k3s.all.multi-node-k3s_1_34
- nixosTests.k3s.all.single-node-k3s_1_32
- nixosTests.k3s.all.single-node-k3s_1_33
- nixosTests.k3s.all.single-node-k3s_1_34
- nixosTests.rke2.all.auto-deploy-rke2_1_32
- nixosTests.rke2.all.auto-deploy-rke2_1_33
- nixosTests.rke2.all.auto-deploy-rke2_1_34
- nixosTests.rke2.all.configuration-rke2_1_32
- nixosTests.rke2.all.configuration-rke2_1_33
- nixosTests.rke2.all.configuration-rke2_1_34
- nixosTests.rke2.all.etcd-rke2_1_32
- nixosTests.rke2.all.etcd-rke2_1_33
- nixosTests.rke2.all.etcd-rke2_1_34
- nixosTests.rke2.all.multi-node-rke2_1_32
- nixosTests.rke2.all.multi-node-rke2_1_33
- nixosTests.rke2.all.multi-node-rke2_1_34
- nixosTests.rke2.all.single-node-rke2_1_32
- nixosTests.rke2.all.single-node-rke2_1_33
- nixosTests.rke2.all.single-node-rke2_1_34

  :white_check_mark: 1 package built:

- nixpkgs-manual

Reviewed-by: maevii <maevii@users.noreply.github.com>
