From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: add patchset to fix exploitable memory-safety bugs
Date: Sun, 20 Sep 2026 16:08:16 +0000
Message-ID: <564040.r5261017620@nixpkgs.nixlore.dev>
In-Reply-To: <564040@nixpkgs.nixlore.dev>
References: <564040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564040#pullrequestreview-5261017620
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The patches looks reasonable.

For reference it looks like Arch is also applying them: https://gitlab.archlinux.org/archlinux/packaging/packages/iwd/-/commit/a257429ee22f4b6e3205927fa346cfba13189cfb

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564040 --tests`
Commit: `9316d616ba088c63729c9e26b81285df87e34f6f`

---
### `aarch64-linux`

  ✅ 1 package built:

- iwd

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
