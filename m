From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage: use system-libs instead of bundled-libs
Date: Wed, 07 Oct 2026 12:24:37 +0000
Message-ID: <571119.c6037841080@nixpkgs.nixlore.dev>
In-Reply-To: <571119@nixpkgs.nixlore.dev>
References: <571119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571119#issuecomment-6037841080
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571119 --additional-package nixosTests.garage_2 --additional-package nixosTests.garage_1`
Commit: `74dafb7f9eb8de50c42719f3f2f00808b1bc2306`

---
### `x86_64-linux`

  ✅ 4 tests built:

- nixosTests.garage_1.basic
- nixosTests.garage_1.with-3node-replication
- nixosTests.garage_2.basic
- nixosTests.garage_2.with-3node-replication

  ✅ 2 packages built:

- garage (garage_1)
- garage_2
