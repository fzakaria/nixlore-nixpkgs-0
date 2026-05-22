From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bun: add hello test
Date: Fri, 22 May 2026 12:46:33 +0000
Message-ID: <523017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523017
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bun: add hello test

Test necessary to avoid failures like [this](https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4502983182).

I expect this test to catch current Bun failure in WSL2.

CC @DAlperin @jk @thilobillerbeck @cdmistman @diogomdp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523017
base-commit: 7bae259bd3a7f2206e1f987d613e8fa89ddedd75
