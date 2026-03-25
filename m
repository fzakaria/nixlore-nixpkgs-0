From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 11.0.0 -> 11.1.0
Date: Wed, 25 Mar 2026 03:07:53 +0000
Message-ID: <503235.c4122818645@nixpkgs.nixlore.dev>
In-Reply-To: <503235@nixpkgs.nixlore.dev>
References: <503235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503235#issuecomment-4122818645
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503235 -p limine -p limine.passthru.tests`
Commit: [`2a2c3437e838643d2a2c3c5237d730c728c5678e`](https://github.com/NixOS/nixpkgs/commit/2a2c3437e838643d2a2c3c5237d730c728c5678e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a2c3437e838643d2a2c3c5237d730c728c5678e..pull/503235/head))
Merge: [`1c20468cab3baf86352cea840b7bdb5335d5e085`](https://github.com/NixOS/nixpkgs/commit/1c20468cab3baf86352cea840b7bdb5335d5e085)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/23522833691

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
