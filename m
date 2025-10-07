From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renderdoc+pyside2: Fix CMake 4 and add aarch64
Date: Tue, 07 Oct 2025 10:36:41 +0000
Message-ID: <449160.c3376296890@nixpkgs.nixlore.dev>
In-Reply-To: <449160@nixpkgs.nixlore.dev>
References: <449160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449160#issuecomment-3376296890
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449160`
Commit: [`308544b08229604c35ab150e77a17fd344329f8e`](https://github.com/NixOS/nixpkgs/commit/308544b08229604c35ab150e77a17fd344329f8e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/308544b08229604c35ab150e77a17fd344329f8e..pull/449160/head))
Merge: [`3ecce95df21896a08e4fc74ec46fe9c0b16c98b7`](https://github.com/NixOS/nixpkgs/commit/3ecce95df21896a08e4fc74ec46fe9c0b16c98b7)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18308344697

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- kohighlights
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- patray
- patray.dist
- python312Packages.magicgui
- python312Packages.magicgui.dist
- python312Packages.pyside2
- python312Packages.pyside2-tools
- python312Packages.shiboken2
- renderdoc
- renderdoc.dev
- renderdoc.doc
- shadps4
- sl1-to-photon
- sl1-to-photon.dist

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- kohighlights
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- patray
- patray.dist
- python312Packages.magicgui
- python312Packages.magicgui.dist
- python312Packages.pyside2
- python312Packages.pyside2-tools
- python312Packages.shiboken2
- renderdoc
- renderdoc.dev
- renderdoc.doc
- sl1-to-photon
- sl1-to-photon.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python312Packages.shiboken2

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python312Packages.shiboken2
