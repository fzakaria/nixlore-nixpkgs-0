From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] freshrss: fix CVE-2025-62166
Date: Sun, 19 Apr 2026 19:04:55 +0000
Message-ID: <506917.r4136413258@nixpkgs.nixlore.dev>
In-Reply-To: <506917@nixpkgs.nixlore.dev>
References: <506917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506917#pullrequestreview-4136413258
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Patch adjustment looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506917 --additional-package freshrss.tests`
Commit: `bda8662f32052c5bea841055de2f888bf1fb2f9a`

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- freshrss
- freshrss.tests.freshrss.caddy-sqlite
- freshrss.tests.freshrss.extensions
- freshrss.tests.freshrss.http-auth
- freshrss.tests.freshrss.nginx-sqlite
- freshrss.tests.freshrss.none-auth
- freshrss.tests.freshrss.pgsql

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
