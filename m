From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 12.3.3 -> 12.4.0
Date: Thu, 02 Jul 2026 09:46:39 +0000
Message-ID: <537705.c4864380823@nixpkgs.nixlore.dev>
In-Reply-To: <537705@nixpkgs.nixlore.dev>
References: <537705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537705#issuecomment-4864380823
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537705 --package limine-full --package limine.dev --package limine-full.doc --package limine-full.dev --package limine-full.man --package limine.passthru.tests --package limine.doc --package limine.man --package limine`
Commit: `2776b88dcfd25cb617be55f5a75ab34258f95ac1`

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- limine
- limine-full
- limine-full.dev (limine-full.dev.dev, limine-full.dev.doc, limine-full.dev.man)
- limine-full.doc (limine-full.doc.dev, limine-full.doc.doc, limine-full.doc.man)
- limine-full.man (limine-full.man.dev, limine-full.man.doc, limine-full.man.man)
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

  :white_check_mark: 8 packages built:

- limine
- limine-full
- limine-full.dev (limine-full.dev.dev, limine-full.dev.doc, limine-full.dev.man)
- limine-full.doc (limine-full.doc.dev, limine-full.doc.doc, limine-full.doc.man)
- limine-full.man (limine-full.man.dev, limine-full.man.doc, limine-full.man.man)
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)
