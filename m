From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.stripe: use cacert bundle instead of vendored CA file
Date: Fri, 23 Oct 2026 14:49:57 +0000
Message-ID: <577877.r5629999485@nixpkgs.nixlore.dev>
In-Reply-To: <577877@nixpkgs.nixlore.dev>
References: <577877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577877#pullrequestreview-5629999485
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577877 --tests`
Commit: `7c3a206f245019d477e14f4ae5bccf3a715ddc1f`

---
### `x86_64-linux`

  ✅ 1 test built:

- pretix.tests.pretix

  ✅ 4 packages built:

- python313Packages.stripe
- python314Packages.stripe
- gigalixir
- pretix

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
