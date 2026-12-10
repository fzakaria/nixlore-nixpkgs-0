From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apko: 1.2.37 -> 1.5.13
Date: Thu, 10 Dec 2026 20:57:16 +0000
Message-ID: <600493.c7600210818@nixpkgs.nixlore.dev>
In-Reply-To: <600493@nixpkgs.nixlore.dev>
References: <600493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600493#issuecomment-7600210818
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `215f37d298742b65d2b9a90135f577d57c330380`

---
### `x86_64-linux`

  ✅ 1 package built:

- apko

---

This ran on the bump commit (215f37d). The second commit (10627ad) only adds `passthru.updateScript`; the `apko` derivation is identical with and without it.

Assisted by Claude Code (Claude Opus 5.5).
