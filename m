From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine-full: 12.3.1 -> 12.3.2
Date: Fri, 05 Jun 2026 19:46:36 +0000
Message-ID: <528425.c4634942959@nixpkgs.nixlore.dev>
In-Reply-To: <528425@nixpkgs.nixlore.dev>
References: <528425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528425#issuecomment-4634942959
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#528425](https://github.com/NixOS/nixpkgs/pull/528425)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528425 -p limine -p limine.passthru.tests`
Commit: [`8f1ed870e1804df609778bf1befddc9d4a3442d9`](https://github.com/NixOS/nixpkgs/commit/8f1ed870e1804df609778bf1befddc9d4a3442d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f1ed870e1804df609778bf1befddc9d4a3442d9..pull/528425/head))
Merge: [`3e1d1f8421acf45a87927bfb60dacdffbef4226a`](https://github.com/NixOS/nixpkgs/commit/3e1d1f8421acf45a87927bfb60dacdffbef4226a)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/27036139770

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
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
