From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: use `systemdMinimal`, {crun,conmon}: minor cleanup
Date: Thu, 04 Dec 2025 01:27:27 +0000
Message-ID: <462533.c3609529646@nixpkgs.nixlore.dev>
In-Reply-To: <462533@nixpkgs.nixlore.dev>
References: <462533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462533#issuecomment-3609529646
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462533 --additional-package crun.passthru.tests --additional-package podman.passthru.tests --additional-package conmon.passthru.tests`
Commit: `d060dee75bcae416a63de584c3aa58a663402539`

---
### `x86_64-linux`

  :white_check_mark: 32 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- buildah
- buildah.man
- conmon
- conmon.passthru.tests.cri-o
- crun.passthru.tests.podman (conmon.passthru.tests.podman, podman.passthru.tests.podman)
- cri-o
- cri-o.man
- crun
- hci
- hercules-ci-agent
- krunvm
- out-of-tree
- podman
- podman-desktop
- podman.man
- podman.passthru.tests.oci-containers-podman
- podman.passthru.tests.podman-tls-ghostunnel
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup
- singularity
- singularity-overriden-nixos
- udocker
- udocker.dist

---
### `aarch64-linux`

  :white_check_mark: 32 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- buildah
- buildah.man
- conmon
- conmon.passthru.tests.cri-o
- crun.passthru.tests.podman (conmon.passthru.tests.podman, podman.passthru.tests.podman)
- cri-o
- cri-o.man
- crun
- hci
- hercules-ci-agent
- krunvm
- out-of-tree
- podman
- podman-desktop
- podman.man
- podman.passthru.tests.oci-containers-podman
- podman.passthru.tests.podman-tls-ghostunnel
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup
- singularity
- singularity-overriden-nixos
- udocker
- udocker.dist
