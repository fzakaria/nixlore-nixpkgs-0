From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: update all packages
Date: Fri, 07 Aug 2026 17:09:41 +0000
Message-ID: <549974.r4885001462@nixpkgs.nixlore.dev>
In-Reply-To: <549974@nixpkgs.nixlore.dev>
References: <549974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549974#pullrequestreview-4885001462
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Beat me to it again, thanks!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549974 --additional-package nixosTests.k3s.all`
Commit: `c14f5174e280103a2ae86274a55adbb01108f02b`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 16 tests built:

- nixosTests.k3s.all.configuration-k3s_1_33
- nixosTests.k3s.all.configuration-k3s_1_34
- nixosTests.k3s.all.configuration-k3s_1_35
- nixosTests.k3s.all.configuration-k3s_1_36
- nixosTests.k3s.all.etcd-k3s_1_33
- nixosTests.k3s.all.etcd-k3s_1_34
- nixosTests.k3s.all.etcd-k3s_1_35
- nixosTests.k3s.all.etcd-k3s_1_36
- nixosTests.k3s.all.multi-node-k3s_1_33
- nixosTests.k3s.all.multi-node-k3s_1_34
- nixosTests.k3s.all.multi-node-k3s_1_35
- nixosTests.k3s.all.multi-node-k3s_1_36
- nixosTests.k3s.all.single-node-k3s_1_33
- nixosTests.k3s.all.single-node-k3s_1_34
- nixosTests.k3s.all.single-node-k3s_1_35
- nixosTests.k3s.all.single-node-k3s_1_36

  :white_check_mark: 4 packages built:

- k3s (k3s_1_35)
- k3s_1_33
- k3s_1_34
- k3s_1_36

Reviewed-by: maevii <maevii@users.noreply.github.com>
