From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: enable cgo to fix zstd decompression crash
Date: Sat, 03 Oct 2026 04:37:43 +0000
Message-ID: <569661.c5965587167@nixpkgs.nixlore.dev>
In-Reply-To: <569661@nixpkgs.nixlore.dev>
References: <569661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569661#issuecomment-5965587167
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569661 --additional-package victoriametrics.tests`
Commit: `f71476e8faba8240824d77877d2da77cc42e6d00`

---
### `x86_64-linux`

  ✅ 3 tests built:

- victoriametrics.tests.external-promscrape-config
- victoriametrics.tests.remote-write
- victoriametrics.tests.vmalert

  ✅ 2 packages built:

- victoriametrics
- vmagent
