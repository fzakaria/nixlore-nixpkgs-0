From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: enable `strictflexarrays1` hardening flag by default
Date: Wed, 21 Jan 2026 05:05:51 +0000
Message-ID: <473648.c3776170902@nixpkgs.nixlore.dev>
In-Reply-To: <473648@nixpkgs.nixlore.dev>
References: <473648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473648#issuecomment-3776170902
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473648 --package sqlite`
Commit: `6980bafab2c123b5cec01e61a5e57e313926c977`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- sqlite
- sqlite.bin (sqlite.bin.bin, sqlite.bin.dev, sqlite.bin.doc, sqlite.bin.man)
- sqlite.dev (sqlite.dev.bin, sqlite.dev.dev, sqlite.dev.doc, sqlite.dev.man)
- sqlite.doc (sqlite.doc.bin, sqlite.doc.dev, sqlite.doc.doc, sqlite.doc.man)
- sqlite.man (sqlite.man.bin, sqlite.man.dev, sqlite.man.doc, sqlite.man.man)
