From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 12.4.2 -> 12.5.0
Date: Sun, 19 Jul 2026 08:14:56 +0000
Message-ID: <543445.c5014992864@nixpkgs.nixlore.dev>
In-Reply-To: <543445@nixpkgs.nixlore.dev>
References: <543445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543445#issuecomment-5014992864
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 543445 -p limine -p limine.passthru.tests`
Commit: [`3e2eaba6037a02edee74c77024fe45c9b4b2e479`](https://github.com/NixOS/nixpkgs/commit/3e2eaba6037a02edee74c77024fe45c9b4b2e479) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e2eaba6037a02edee74c77024fe45c9b4b2e479..pull/543445/head))
Merge: [`41d133a12f2d816e5926eece27ead7225a1c73fb`](https://github.com/NixOS/nixpkgs/commit/41d133a12f2d816e5926eece27ead7225a1c73fb)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/29679240460

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
- limine.passthru.tests.additionalFiles
- limine.passthru.tests.bios
- limine.passthru.tests.checksum
- limine.passthru.tests.distroName
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- limine.passthru.tests.checksum
- limine.passthru.tests.distroName
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

  :white_check_mark: 4 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
