From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 10.7.0 -> 10.8.0
Date: Mon, 23 Feb 2026 03:44:39 +0000
Message-ID: <493189.c3942445935@nixpkgs.nixlore.dev>
In-Reply-To: <493189@nixpkgs.nixlore.dev>
References: <493189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493189#issuecomment-3942445935
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493189 -p limine -p limine.passthru.tests`
Commit: [`da15c2b4d9b1cb38610f4bd0ad8cd12c0486d1d8`](https://github.com/NixOS/nixpkgs/commit/da15c2b4d9b1cb38610f4bd0ad8cd12c0486d1d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da15c2b4d9b1cb38610f4bd0ad8cd12c0486d1d8..pull/493189/head))
Merge: [`abcca3b24528a25f4aaaa6f7149c6379be64034e`](https://github.com/NixOS/nixpkgs/commit/abcca3b24528a25f4aaaa6f7149c6379be64034e)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/22292025092

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
- limine.passthru.tests.bios
- limine.passthru.tests.checksum
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- limine.passthru.tests.checksum
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

  :white_check_mark: 4 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
