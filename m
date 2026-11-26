From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lln-libparse: 0-unstable-2025-08-30 -> 0-unstable-2026-11-03
Date: Thu, 26 Nov 2026 23:06:13 +0000
Message-ID: <588993.c7205256040@nixpkgs.nixlore.dev>
In-Reply-To: <588993@nixpkgs.nixlore.dev>
References: <588993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588993#issuecomment-7205256040
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588993 --include-pr 592185 --include-pr 592082`
Commit: `5306d868976697cae6bb07017d2c1401e7e137b4`

---
### `x86_64-linux`

  ✅ 3 packages built:

- python314Packages.lln-libparse
- python313Packages.lln-libparse
- librelane

---
Tested together with #592185 (merged since) and #592082. `librelane` still needs #592082 on master (`pdk-ciel` vs. click 8.5).
