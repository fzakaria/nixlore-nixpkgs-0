From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 10.6.0 -> 10.6.1
Date: Mon, 05 Jan 2026 08:01:09 +0000
Message-ID: <477056.c3709330552@nixpkgs.nixlore.dev>
In-Reply-To: <477056@nixpkgs.nixlore.dev>
References: <477056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477056#issuecomment-3709330552
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477056 --package limine --package limine.passthru.tests`
Commit: [`8de435f22e3f7db4fbfa38a4f0057953b31a47bb`](https://github.com/NixOS/nixpkgs/commit/8de435f22e3f7db4fbfa38a4f0057953b31a47bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8de435f22e3f7db4fbfa38a4f0057953b31a47bb..pull/477056/head))
Merge: [`04eb4bd42aba68e01509155afee3a5ec66b89f45`](https://github.com/NixOS/nixpkgs/commit/04eb4bd42aba68e01509155afee3a5ec66b89f45)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20707644470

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
