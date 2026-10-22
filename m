From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2026.10.1 -> 2026.10.3
Date: Thu, 22 Oct 2026 11:32:16 +0000
Message-ID: <576762.c6339698480@nixpkgs.nixlore.dev>
In-Reply-To: <576762@nixpkgs.nixlore.dev>
References: <576762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576762#issuecomment-6339698480
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576762 --tests`
Commit: `6ed958b166ece07c2ef51894610b876cbcda6a93`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- cloudflared.tests.runs-through-wine64
- cloudflared.tests.runs-through-wine

  ✅ 2 tests built:

- cloudflared.tests.refuses-to-autoupdate
- cloudflared.tests.version

  ✅ 1 package built:

- cloudflared
