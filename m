From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 11.4.0 -> 11.4.1
Date: Sat, 25 Apr 2026 13:46:42 +0000
Message-ID: <512987.c4319742986@nixpkgs.nixlore.dev>
In-Reply-To: <512987@nixpkgs.nixlore.dev>
References: <512987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512987#issuecomment-4319742986
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512987 -p limine -p limine.passthru.tests`
Commit: [`d27cbb4cd3b4464ebd736834acaa8780e991d7ae`](https://github.com/NixOS/nixpkgs/commit/d27cbb4cd3b4464ebd736834acaa8780e991d7ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d27cbb4cd3b4464ebd736834acaa8780e991d7ae..pull/512987/head))
Merge: [`1143017acac2a0459981a14e6b2b37c7637aff65`](https://github.com/NixOS/nixpkgs/commit/1143017acac2a0459981a14e6b2b37c7637aff65)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/24932193173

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
