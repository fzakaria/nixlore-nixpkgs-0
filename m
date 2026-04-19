From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] xxhash: set __structuredAttrs and strictDeps
Date: Sun, 19 Apr 2026 01:20:14 +0000
Message-ID: <511168.c4274921282@nixpkgs.nixlore.dev>
In-Reply-To: <511168@nixpkgs.nixlore.dev>
References: <511168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511168#issuecomment-4274921282
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511168 --package dav1d --package xxhash --package texliveMinimal --package gdb --package ccache`
Commit: `d1d424dee179feeca445ec61ff84d8cd0ce9d584`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- ccache
- ccache.man (ccache.man.man)
- dav1d
- dav1d.dev (dav1d.dev.dev)
- gdb
- texliveMinimal
- texliveMinimal.info (texliveMinimal.info.info, texliveMinimal.info.man)
- texliveMinimal.man (texliveMinimal.man.info, texliveMinimal.man.man)
- xxhash

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- ccache
- ccache.man (ccache.man.man)
- dav1d
- dav1d.dev (dav1d.dev.dev)
- gdb
- texliveMinimal
- texliveMinimal.info (texliveMinimal.info.info, texliveMinimal.info.man)
- texliveMinimal.man (texliveMinimal.man.info, texliveMinimal.man.man)
- xxhash

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- texliveMinimal
- texliveMinimal.info (texliveMinimal.info.info, texliveMinimal.info.man)
- texliveMinimal.man (texliveMinimal.man.info, texliveMinimal.man.man)

  :white_check_mark: 6 packages built:

- ccache
- ccache.man (ccache.man.man)
- dav1d
- dav1d.dev (dav1d.dev.dev)
- gdb
- xxhash

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- texliveMinimal
- texliveMinimal.info (texliveMinimal.info.info, texliveMinimal.info.man)
- texliveMinimal.man (texliveMinimal.man.info, texliveMinimal.man.man)

  :white_check_mark: 6 packages built:

- ccache
- ccache.man (ccache.man.man)
- dav1d
- dav1d.dev (dav1d.dev.dev)
- gdb
- xxhash
