From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] redis: 8.2.2 -> 8.2.3
Date: Sun, 28 Dec 2025 16:50:35 +0000
Message-ID: <474717.c3694881930@nixpkgs.nixlore.dev>
In-Reply-To: <474717@nixpkgs.nixlore.dev>
References: <474717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474717#issuecomment-3694881930
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474717 --additional-package nixosTests.redis`
Commit: `fe97faac303475907bfb2f8d8dcc56ede46e0cc2`

---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.redis.redis
- nixosTests.redis.valkey

  :white_check_mark: 3 packages built:

- discourse
- discourseAllPlugins
- redis

---
### `aarch64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.redis.redis
- nixosTests.redis.valkey

  :white_check_mark: 3 packages built:

- discourse
- discourseAllPlugins
- redis
