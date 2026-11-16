From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] k3s: update all packages
Date: Mon, 16 Nov 2026 11:34:43 +0000
Message-ID: <588963.r5919303470@nixpkgs.nixlore.dev>
In-Reply-To: <588963@nixpkgs.nixlore.dev>
References: <588963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588963#pullrequestreview-5919303470
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588963 --additional-package nixosTests.k3s.all`
Commit: `f5c5ede716b25d67c63e447cd0e14810f3892bae`

---
### `x86_64-linux`

  ✅ 24 tests built:

- nixosTests.k3s.all.auto-deploy-k3s_1_36
- nixosTests.k3s.all.auto-deploy-k3s_1_37
- nixosTests.k3s.all.auto-deploy-k3s_1_35
- nixosTests.k3s.all.auto-deploy-k3s_1_34
- nixosTests.k3s.all.configuration-k3s_1_34
- nixosTests.k3s.all.configuration-k3s_1_36
- nixosTests.k3s.all.configuration-k3s_1_35
- nixosTests.k3s.all.etcd-k3s_1_35
- nixosTests.k3s.all.etcd-k3s_1_34
- nixosTests.k3s.all.configuration-k3s_1_37
- nixosTests.k3s.all.etcd-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_37
- nixosTests.k3s.all.image-upgrade-k3s_1_34
- nixosTests.k3s.all.image-upgrade-k3s_1_35
- nixosTests.k3s.all.image-upgrade-k3s_1_36
- nixosTests.k3s.all.image-upgrade-k3s_1_37
- nixosTests.k3s.all.single-node-k3s_1_34
- nixosTests.k3s.all.multi-node-k3s_1_34
- nixosTests.k3s.all.single-node-k3s_1_35
- nixosTests.k3s.all.multi-node-k3s_1_35
- nixosTests.k3s.all.multi-node-k3s_1_36
- nixosTests.k3s.all.multi-node-k3s_1_37
- nixosTests.k3s.all.single-node-k3s_1_36
- nixosTests.k3s.all.single-node-k3s_1_37

  ✅ 4 packages built:

- k3s (k3s_1_36)
- k3s_1_34
- k3s_1_35
- k3s_1_37
