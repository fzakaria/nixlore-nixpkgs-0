From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 10.5.0 -> 10.5.1
Date: Fri, 26 Dec 2025 15:41:37 +0000
Message-ID: <474363.c3693031301@nixpkgs.nixlore.dev>
In-Reply-To: <474363@nixpkgs.nixlore.dev>
References: <474363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474363#issuecomment-3693031301
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474363 --package limine --package limine.passthru.tests`
Commit: [`1c07447e1df5e854f959880f9c16f841b34f9a02`](https://github.com/NixOS/nixpkgs/commit/1c07447e1df5e854f959880f9c16f841b34f9a02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c07447e1df5e854f959880f9c16f841b34f9a02..pull/474363/head))
Merge: [`1358d923d077d5fec40b761a5885cd4634b4bdd9`](https://github.com/NixOS/nixpkgs/commit/1358d923d077d5fec40b761a5885cd4634b4bdd9)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20524954961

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
