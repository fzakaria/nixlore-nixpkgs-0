From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] yeswiki: 4.4.2 -> 4.6.7
Date: Tue, 15 Sep 2026 07:20:58 +0000
Message-ID: <563009.r5206804866@nixpkgs.nixlore.dev>
In-Reply-To: <563009@nixpkgs.nixlore.dev>
References: <563009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563009#pullrequestreview-5206804866
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Given the severity of the security issues being fixed, the breaking changes with the removal of the legacy JSONP endpoint seems like a fair trade-off.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563009`
Commit: `f6ccbc892e1b39a4c56cc86ca182f8772a1839d2`

---
### `x86_64-linux`

  ✅ 1 package built:

- yeswiki

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
