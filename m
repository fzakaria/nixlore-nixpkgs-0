From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcio: 1.8.8 -> 1.10.0
Date: Thu, 12 Nov 2026 19:56:36 +0000
Message-ID: <585934.r5881125813@nixpkgs.nixlore.dev>
In-Reply-To: <585934@nixpkgs.nixlore.dev>
References: <585934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585934#pullrequestreview-5881125813
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine. The `__darwinAllowLocalNetworking` should be good enough for the tests on Darwin.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585934`
Commit: `eb84118dfad99df946d587b62d0730de64b692ee`

---
### `x86_64-linux`

  ✅ 1 package built:

- fulcio

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
