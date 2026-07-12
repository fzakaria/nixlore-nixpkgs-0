From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gittuf: 0.12.0 -> 0.15.0
Date: Sun, 12 Jul 2026 18:05:23 +0000
Message-ID: <540875.r4680520037@nixpkgs.nixlore.dev>
In-Reply-To: <540875@nixpkgs.nixlore.dev>
References: <540875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540875#pullrequestreview-4680520037
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Security issues in transitive deps:
https://github.com/sigstore/gitsign/security/advisories/GHSA-7rmh-48mx-2vwc
https://github.com/go-git/go-git/security/advisories/GHSA-389r-gv7p-r3rp

Looks fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540875`
Commit: `dae13962a07dee5511a13eeae5f46ed0100a9f4b`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gittuf

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
