From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] nebula: 1.10.2 -> 1.10.3
Date: Sat, 07 Feb 2026 18:25:45 +0000
Message-ID: <488013.c3865043271@nixpkgs.nixlore.dev>
In-Reply-To: <488013@nixpkgs.nixlore.dev>
References: <488013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488013#issuecomment-3865043271
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488013 --additional-package nixosTests.nebula --additional-package nebula.passthru.tests`
Commit: `c112d0f59ae793fd98a9fa803a2f9762d1757c66`

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.nebula.connectivity (nebula.passthru.tests.connectivity)
- nixosTests.nebula.reload (nebula.passthru.tests.reload)

  :white_check_mark: 4 packages built:

- nebula
- nebula-lighthouse-service
- nebula-lighthouse-service.dist
- nebula.passthru.tests.e2e
