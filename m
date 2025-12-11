From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] gns3-{gui,server}: 2.2.54 -> 2.2.55
Date: Thu, 11 Dec 2025 21:45:47 +0000
Message-ID: <469747.c3643914218@nixpkgs.nixlore.dev>
In-Reply-To: <469747@nixpkgs.nixlore.dev>
References: <469747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469747#issuecomment-3643914218
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469747 --additional-package gns3-server.passthru.tests.version --additional-package gns3-gui.passthru.tests.version --additional-package nixosTests.gns3-server`
Commit: `a54b572322c30307b7839b360db6b891062c170f`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.gns3-server

  :white_check_mark: 6 packages built:

- gns3-gui (gns3Packages.guiPreview, gns3Packages.guiStable)
- gns3-gui.dist (gns3Packages.guiPreview.dist, gns3Packages.guiStable.dist)
- gns3-gui.passthru.tests.version
- gns3-server (gns3Packages.serverPreview, gns3Packages.serverStable)
- gns3-server.dist (gns3Packages.serverPreview.dist, gns3Packages.serverStable.dist)
- gns3-server.passthru.tests.version

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- nixosTests.gns3-server

  :white_check_mark: 6 packages built:

- gns3-gui (gns3Packages.guiPreview, gns3Packages.guiStable)
- gns3-gui.dist (gns3Packages.guiPreview.dist, gns3Packages.guiStable.dist)
- gns3-gui.passthru.tests.version
- gns3-server (gns3Packages.serverPreview, gns3Packages.serverStable)
- gns3-server.dist (gns3Packages.serverPreview.dist, gns3Packages.serverStable.dist)
- gns3-server.passthru.tests.version
