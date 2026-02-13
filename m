From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_33: 2.33.2 -> 2.33.3
Date: Fri, 13 Feb 2026 18:05:53 +0000
Message-ID: <490170.c3898579942@nixpkgs.nixlore.dev>
In-Reply-To: <490170@nixpkgs.nixlore.dev>
References: <490170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490170#issuecomment-3898579942
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490170 --additional-package nixVersions.latest.tests`
Commit: `d5eccb04b6e1fd7186a3d0dbb43403e619d402ca`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- nixVersions.latest.tests.nixi686
- nixVersions.latest.tests.nixi686.dev
- nixVersions.latest.tests.nixi686.doc
- nixVersions.latest.tests.nixi686.man

  :white_check_mark: 18 packages built:

- colmena
- hydra
- hydra.doc
- nix-eval-jobs
- nix-eval-jobs.dev
- nix-fast-build
- nix-fast-build.dist
- nixVersions.latest (nixVersions.nix_2_33)
- nixVersions.latest.dev (nixVersions.nix_2_33.dev)
- nixVersions.latest.doc (nixVersions.nix_2_33.doc)
- nixVersions.latest.man (nixVersions.nix_2_33.man)
- nixVersions.latest.tests.misc
- nixVersions.latest.tests.nixpkgs-lib
- nixVersions.latest.tests.pkg-config
- nixVersions.latest.tests.simpleUefiSystemdBoot
- nixVersions.latest.tests.srcVersion
- nixVersions.latest.tests.upgrade
- tests.lib-tests
