From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harfbuzz: 13.2.1 -> 14.5.0
Date: Wed, 30 Sep 2026 13:08:38 +0000
Message-ID: <524641.c5911945154@nixpkgs.nixlore.dev>
In-Reply-To: <524641@nixpkgs.nixlore.dev>
References: <524641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524641#issuecomment-5911945154
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by building the default test packages + harbuzz with all options + harbuzz with llvm 23.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package gtk3 --package harfbuzz --package gimp`
Commit: `84dde2b615491f5c4dec0bb6a21eca88c2cee08a`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gimp
- gtk3
- harfbuzz
