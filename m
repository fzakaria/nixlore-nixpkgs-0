From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rke2_1_37: init at 1.37.1+rke2r1
Date: Mon, 02 Nov 2026 21:00:35 +0000
Message-ID: <563724.c6588335259@nixpkgs.nixlore.dev>
In-Reply-To: <563724@nixpkgs.nixlore.dev>
References: <563724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563724#issuecomment-6588335259
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing tests are fixed on master

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563724 --additional-package nixosTests.rke2.all`
Commit: `7e0660fa6fe248e2dca151f30897f9b0e54ef482`

---
### `x86_64-linux`

  ✅ 24 tests built:

- nixosTests.rke2.all.configuration-rke2_1_35
- nixosTests.rke2.all.auto-deploy-rke2_1_34
- nixosTests.rke2.all.configuration-rke2_1_34
- nixosTests.rke2.all.configuration-rke2_1_36
- nixosTests.rke2.all.auto-deploy-rke2_1_35
- nixosTests.rke2.all.auto-deploy-rke2_1_37
- nixosTests.rke2.all.auto-deploy-rke2_1_36
- nixosTests.rke2.all.configuration-rke2_1_37
- nixosTests.rke2.all.etcd-rke2_1_36
- nixosTests.rke2.all.etcd-rke2_1_35
- nixosTests.rke2.all.etcd-rke2_1_34
- nixosTests.rke2.all.etcd-rke2_1_37
- nixosTests.rke2.all.image-upgrade-rke2_1_35
- nixosTests.rke2.all.image-upgrade-rke2_1_34
- nixosTests.rke2.all.image-upgrade-rke2_1_36
- nixosTests.rke2.all.single-node-rke2_1_34
- nixosTests.rke2.all.image-upgrade-rke2_1_37
- nixosTests.rke2.all.multi-node-rke2_1_34
- nixosTests.rke2.all.multi-node-rke2_1_35
- nixosTests.rke2.all.multi-node-rke2_1_36
- nixosTests.rke2.all.multi-node-rke2_1_37
- nixosTests.rke2.all.single-node-rke2_1_36
- nixosTests.rke2.all.single-node-rke2_1_35
- nixosTests.rke2.all.single-node-rke2_1_37

  ✅ 4 packages built:

- rke2_1_37 (rke2_latest)
- rke2 (rke2_1_36)
- rke2_1_34
- rke2_1_35
