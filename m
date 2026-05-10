From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] redis: 8.2.3 -> 8.6.3, adopt
Date: Sun, 10 May 2026 13:30:35 +0000
Message-ID: <517538.r4259418732@nixpkgs.nixlore.dev>
In-Reply-To: <517538@nixpkgs.nixlore.dev>
References: <517538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517538#pullrequestreview-4259418732
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517538 --additional-package redis.tests`
Commit: `8f1c50c3f8c6ed9fdf51125b7f8d7d6de077b087`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- redis.tests.redis.valkey

  :white_check_mark: 4 packages built:

- discourse
- discourseAllPlugins
- redis
- redis.tests.redis.redis

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
