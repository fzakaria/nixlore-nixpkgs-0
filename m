From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rke2: fix import of airgap core image tarballs
Date: Sun, 25 Oct 2026 19:13:12 +0000
Message-ID: <578936.c6401967281@nixpkgs.nixlore.dev>
In-Reply-To: <578936@nixpkgs.nixlore.dev>
References: <578936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578936#issuecomment-6401967281
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578936 --additional-package nixosTests.rke2.all`
Commit: `37f4b9a2f9f14fed604032247dd9e28d4415d36a`

---
### `x86_64-linux`

  ✅ 18 tests built:

- nixosTests.rke2.all.auto-deploy-rke2_1_34
- nixosTests.rke2.all.auto-deploy-rke2_1_36
- nixosTests.rke2.all.configuration-rke2_1_35
- nixosTests.rke2.all.auto-deploy-rke2_1_35
- nixosTests.rke2.all.configuration-rke2_1_34
- nixosTests.rke2.all.configuration-rke2_1_36
- nixosTests.rke2.all.etcd-rke2_1_34
- nixosTests.rke2.all.etcd-rke2_1_35
- nixosTests.rke2.all.image-upgrade-rke2_1_34
- nixosTests.rke2.all.image-upgrade-rke2_1_36
- nixosTests.rke2.all.image-upgrade-rke2_1_35
- nixosTests.rke2.all.etcd-rke2_1_36
- nixosTests.rke2.all.single-node-rke2_1_35
- nixosTests.rke2.all.single-node-rke2_1_34
- nixosTests.rke2.all.single-node-rke2_1_36
- nixosTests.rke2.all.multi-node-rke2_1_34
- nixosTests.rke2.all.multi-node-rke2_1_36
- nixosTests.rke2.all.multi-node-rke2_1_35

  ✅ 3 packages built:

- rke2 (rke2_stable, rke2_1_35)
- rke2_1_36 (rke2_latest)
- rke2_1_34
