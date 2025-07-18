From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.24.0 -> 1.24.1
Date: Fri, 18 Jul 2025 05:25:03 +0000
Message-ID: <426278.r3031861685@nixpkgs.nixlore.dev>
In-Reply-To: <426278@nixpkgs.nixlore.dev>
References: <426278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426278#pullrequestreview-3031861685
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

When sandbox mode was off, the build on Darwin worked.

So, the Darwin sandbox problem seems unrelated to these version updates. I may fix it in a separate PR.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426278`
Commit: `75079ff0ee02db14356f7c6b0f97a780f19a390c`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- shogihome

Reviewed-by: kachick <kachick@users.noreply.github.com>
