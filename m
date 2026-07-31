From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.10.0 -> 0.12.0
Date: Fri, 31 Jul 2026 00:02:36 +0000
Message-ID: <525531.r4824213957@nixpkgs.nixlore.dev>
In-Reply-To: <525531@nixpkgs.nixlore.dev>
References: <525531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525531#pullrequestreview-4824213957
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and works on my machine. TMPDIR is not fixed, but 0.12.0 updated various dependencies and they contain security updates. => Unless someone speaks up, I plan to merge this somewhere later today/tomorrow.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525531`
Commit: `c32fa56fd8d71cfd9f8816b0c04db2eb3530a179`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oniux

Reviewed-by: tnias <tnias@users.noreply.github.com>
