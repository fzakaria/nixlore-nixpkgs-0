From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] k3s: update all packages
Date: Mon, 07 Dec 2026 21:51:16 +0000
Message-ID: <598663.r6230251680@nixpkgs.nixlore.dev>
In-Reply-To: <598663@nixpkgs.nixlore.dev>
References: <598663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598663#pullrequestreview-6230251680
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, thank you!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598663 --additional-package nixosTests.k3s.all`
Commit: `0b42b6cecfcecb6fcbe3774d4daa816298837c62`

---
### `x86_64-linux`

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- k3s_1_34

  ✅ 18 tests built:

- nixosTests.k3s.all.auto-deploy-k3s_1_35
- nixosTests.k3s.all.auto-deploy-k3s_1_37
- nixosTests.k3s.all.auto-deploy-k3s_1_36
- nixosTests.k3s.all.configuration-k3s_1_35
- nixosTests.k3s.all.configuration-k3s_1_36
- nixosTests.k3s.all.configuration-k3s_1_37
- nixosTests.k3s.all.etcd-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_35
- nixosTests.k3s.all.etcd-k3s_1_37
- nixosTests.k3s.all.image-upgrade-k3s_1_35
- nixosTests.k3s.all.image-upgrade-k3s_1_36
- nixosTests.k3s.all.image-upgrade-k3s_1_37
- nixosTests.k3s.all.multi-node-k3s_1_35
- nixosTests.k3s.all.single-node-k3s_1_35
- nixosTests.k3s.all.single-node-k3s_1_36
- nixosTests.k3s.all.multi-node-k3s_1_36
- nixosTests.k3s.all.multi-node-k3s_1_37
- nixosTests.k3s.all.single-node-k3s_1_37

  ✅ 3 packages built:

- k3s (k3s_1_36)
- k3s_1_37
- k3s_1_35
