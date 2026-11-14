From: "jaysa68" <jaysa68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd_3_5, etcd_3_6: fix test with Go 1.27
Date: Sat, 14 Nov 2026 04:51:31 +0000
Message-ID: <587960.c6871988341@nixpkgs.nixlore.dev>
In-Reply-To: <587960@nixpkgs.nixlore.dev>
References: <587960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587960#issuecomment-6871988341
X-GitHub-Login: jaysa68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587960 --additional-package etcd_3_6.tests --additional-package etcd_3_5.tests`
Commit: `43d14a3a47a58be984855f86a0db27b45530ae09`

---
### `x86_64-linux`

  ✅ 4 tests built:

- etcd_3_5.tests.single-node
- etcd_3_6.tests.single-node
- etcd_3_5.tests.multi-node
- etcd_3_6.tests.multi-node

  ✅ 2 packages built:

- etcd_3_5
- etcd_3_6
