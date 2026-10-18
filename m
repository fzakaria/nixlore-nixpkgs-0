From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: quick fix for CVE-2026-110698
Date: Sun, 18 Oct 2026 18:00:39 +0000
Message-ID: <574675.r5564180882@nixpkgs.nixlore.dev>
In-Reply-To: <574675@nixpkgs.nixlore.dev>
References: <574675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574675#pullrequestreview-5564180882
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine, let's try to backport it like that. The patch is small, it might apply cleanly on 26.05.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574675`
Commit: `703eb616f135dbeaeb23afd466adff8aba3d97fa`

---
### `x86_64-linux`

  ✅ 1 package built:

- praat

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
