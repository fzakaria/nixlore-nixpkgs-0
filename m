From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Thu, 30 Jul 2026 06:02:54 +0000
Message-ID: <515744.c5127206783@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#issuecomment-5127206783
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515744`
Commit: [`caa66ce1fdeccd3a2e2158bd22836cb5a196abe3`](https://github.com/NixOS/nixpkgs/commit/caa66ce1fdeccd3a2e2158bd22836cb5a196abe3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/caa66ce1fdeccd3a2e2158bd22836cb5a196abe3..pull/515744/head))
Merge: [`d849e135d023aa8a6b6578d24d1b2e98c05114e9`](https://github.com/NixOS/nixpkgs/commit/d849e135d023aa8a6b6578d24d1b2e98c05114e9)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/30517241720

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 61 packages built:

- comfyui
- python313Packages.comfy-aimdo
- python313Packages.comfy-aimdo.dist
- python313Packages.comfy-angle
- python313Packages.comfy-angle.dist
- python313Packages.comfy-kitchen
- python313Packages.comfy-kitchen.dist
- python313Packages.comfyui-embedded-docs
- python313Packages.comfyui-embedded-docs.dist
- python313Packages.comfyui-frontend-package
- python313Packages.comfyui-frontend-package.dist
- python313Packages.comfyui-manager
- python313Packages.comfyui-manager.dist
- python313Packages.comfyui-workflow-templates
- python313Packages.comfyui-workflow-templates-core
- python313Packages.comfyui-workflow-templates-core.dist
- python313Packages.comfyui-workflow-templates-json
- python313Packages.comfyui-workflow-templates-json.dist
- python313Packages.comfyui-workflow-templates-media-api
- python313Packages.comfyui-workflow-templates-media-api.dist
- python313Packages.comfyui-workflow-templates-media-assets-01
- python313Packages.comfyui-workflow-templates-media-assets-01.dist
- python313Packages.comfyui-workflow-templates-media-image
- python313Packages.comfyui-workflow-templates-media-image.dist
- python313Packages.comfyui-workflow-templates-media-other
- python313Packages.comfyui-workflow-templates-media-other.dist
- python313Packages.comfyui-workflow-templates-media-video
- python313Packages.comfyui-workflow-templates-media-video.dist
- python313Packages.comfyui-workflow-templates.dist
- python313Packages.spandrel
- python313Packages.spandrel.dist
- python314Packages.comfy-aimdo
- python314Packages.comfy-aimdo.dist
- python314Packages.comfy-angle
- python314Packages.comfy-angle.dist
- python314Packages.comfy-kitchen
- python314Packages.comfy-kitchen.dist
- python314Packages.comfyui-embedded-docs
- python314Packages.comfyui-embedded-docs.dist
- python314Packages.comfyui-frontend-package
- python314Packages.comfyui-frontend-package.dist
- python314Packages.comfyui-manager
- python314Packages.comfyui-manager.dist
- python314Packages.comfyui-workflow-templates
- python314Packages.comfyui-workflow-templates-core
- python314Packages.comfyui-workflow-templates-core.dist
- python314Packages.comfyui-workflow-templates-json
- python314Packages.comfyui-workflow-templates-json.dist
- python314Packages.comfyui-workflow-templates-media-api
- python314Packages.comfyui-workflow-templates-media-api.dist
- python314Packages.comfyui-workflow-templates-media-assets-01
- python314Packages.comfyui-workflow-templates-media-assets-01.dist
- python314Packages.comfyui-workflow-templates-media-image
- python314Packages.comfyui-workflow-templates-media-image.dist
- python314Packages.comfyui-workflow-templates-media-other
- python314Packages.comfyui-workflow-templates-media-other.dist
- python314Packages.comfyui-workflow-templates-media-video
- python314Packages.comfyui-workflow-templates-media-video.dist
- python314Packages.comfyui-workflow-templates.dist
- python314Packages.spandrel
- python314Packages.spandrel.dist

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- comfyui
- python313Packages.comfy-aimdo
- python313Packages.comfy-aimdo.dist
- python314Packages.comfy-aimdo
- python314Packages.comfy-aimdo.dist

  :white_check_mark: 56 packages built:

- python313Packages.comfy-angle
- python313Packages.comfy-angle.dist
- python313Packages.comfy-kitchen
- python313Packages.comfy-kitchen.dist
- python313Packages.comfyui-embedded-docs
- python313Packages.comfyui-embedded-docs.dist
- python313Packages.comfyui-frontend-package
- python313Packages.comfyui-frontend-package.dist
- python313Packages.comfyui-manager
- python313Packages.comfyui-manager.dist
- python313Packages.comfyui-workflow-templates
- python313Packages.comfyui-workflow-templates-core
- python313Packages.comfyui-workflow-templates-core.dist
- python313Packages.comfyui-workflow-templates-json
- python313Packages.comfyui-workflow-templates-json.dist
- python313Packages.comfyui-workflow-templates-media-api
- python313Packages.comfyui-workflow-templates-media-api.dist
- python313Packages.comfyui-workflow-templates-media-assets-01
- python313Packages.comfyui-workflow-templates-media-assets-01.dist
- python313Packages.comfyui-workflow-templates-media-image
- python313Packages.comfyui-workflow-templates-media-image.dist
- python313Packages.comfyui-workflow-templates-media-other
- python313Packages.comfyui-workflow-templates-media-other.dist
- python313Packages.comfyui-workflow-templates-media-video
- python313Packages.comfyui-workflow-templates-media-video.dist
- python313Packages.comfyui-workflow-templates.dist
- python313Packages.spandrel
- python313Packages.spandrel.dist
- python314Packages.comfy-angle
- python314Packages.comfy-angle.dist
- python314Packages.comfy-kitchen
- python314Packages.comfy-kitchen.dist
- python314Packages.comfyui-embedded-docs
- python314Packages.comfyui-embedded-docs.dist
- python314Packages.comfyui-frontend-package
- python314Packages.comfyui-frontend-package.dist
- python314Packages.comfyui-manager
- python314Packages.comfyui-manager.dist
- python314Packages.comfyui-workflow-templates
- python314Packages.comfyui-workflow-templates-core
- python314Packages.comfyui-workflow-templates-core.dist
- python314Packages.comfyui-workflow-templates-json
- python314Packages.comfyui-workflow-templates-json.dist
- python314Packages.comfyui-workflow-templates-media-api
- python314Packages.comfyui-workflow-templates-media-api.dist
- python314Packages.comfyui-workflow-templates-media-assets-01
- python314Packages.comfyui-workflow-templates-media-assets-01.dist
- python314Packages.comfyui-workflow-templates-media-image
- python314Packages.comfyui-workflow-templates-media-image.dist
- python314Packages.comfyui-workflow-templates-media-other
- python314Packages.comfyui-workflow-templates-media-other.dist
- python314Packages.comfyui-workflow-templates-media-video
- python314Packages.comfyui-workflow-templates-media-video.dist
- python314Packages.comfyui-workflow-templates.dist
- python314Packages.spandrel
- python314Packages.spandrel.dist

---

Error logs: `aarch64-linux`

python313Packages.comfy-aimdo
<pre>  to work with policies introduced by &lt;max&gt; or earlier.

CMake Error at /nix/store/18mxd9307pdagiwr8sv9ssnxcxrmy5qi-cmake-4.3.4/share/cmake-4.3/Modules/ExternalProject/shared_internal_commands.cmake:928 (message):
  error: could not find git for clone of external_capstone
Call Stack (most recent call first):
  /nix/store/18mxd9307pdagiwr8sv9ssnxcxrmy5qi-cmake-4.3.4/share/cmake-4.3/Modules/ExternalProject.cmake:3262 (_ep_add_download_command)
  CMakeLists.txt:7 (ExternalProject_Add)

-- Configuring incomplete, errors occurred!
make: Makefile: No such file or directory
make: *** No rule to make target &#x27;Makefile&#x27;.  Stop.
CMake Error at CMakeLists.txt:98 (file):
  file failed to open for reading (No such file or directory):

    /build/source/build/funchook-1.1.3-capstone/capstone-src/CMakeLists.txt

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.comfy-aimdo
- python313Packages.comfy-aimdo.dist
- python314Packages.comfy-aimdo
- python314Packages.comfy-aimdo.dist

  :white_check_mark: 52 packages built:

- python313Packages.comfy-kitchen
- python313Packages.comfy-kitchen.dist
- python313Packages.comfyui-embedded-docs
- python313Packages.comfyui-embedded-docs.dist
- python313Packages.comfyui-frontend-package
- python313Packages.comfyui-frontend-package.dist
- python313Packages.comfyui-manager
- python313Packages.comfyui-manager.dist
- python313Packages.comfyui-workflow-templates
- python313Packages.comfyui-workflow-templates-core
- python313Packages.comfyui-workflow-templates-core.dist
- python313Packages.comfyui-workflow-templates-json
- python313Packages.comfyui-workflow-templates-json.dist
- python313Packages.comfyui-workflow-templates-media-api
- python313Packages.comfyui-workflow-templates-media-api.dist
- python313Packages.comfyui-workflow-templates-media-assets-01
- python313Packages.comfyui-workflow-templates-media-assets-01.dist
- python313Packages.comfyui-workflow-templates-media-image
- python313Packages.comfyui-workflow-templates-media-image.dist
- python313Packages.comfyui-workflow-templates-media-other
- python313Packages.comfyui-workflow-templates-media-other.dist
- python313Packages.comfyui-workflow-templates-media-video
- python313Packages.comfyui-workflow-templates-media-video.dist
- python313Packages.comfyui-workflow-templates.dist
- python313Packages.spandrel
- python313Packages.spandrel.dist
- python314Packages.comfy-kitchen
- python314Packages.comfy-kitchen.dist
- python314Packages.comfyui-embedded-docs
- python314Packages.comfyui-embedded-docs.dist
- python314Packages.comfyui-frontend-package
- python314Packages.comfyui-frontend-package.dist
- python314Packages.comfyui-manager
- python314Packages.comfyui-manager.dist
- python314Packages.comfyui-workflow-templates
- python314Packages.comfyui-workflow-templates-core
- python314Packages.comfyui-workflow-templates-core.dist
- python314Packages.comfyui-workflow-templates-json
- python314Packages.comfyui-workflow-templates-json.dist
- python314Packages.comfyui-workflow-templates-media-api
- python314Packages.comfyui-workflow-templates-media-api.dist
- python314Packages.comfyui-workflow-templates-media-assets-01
- python314Packages.comfyui-workflow-templates-media-assets-01.dist
- python314Packages.comfyui-workflow-templates-media-image
- python314Packages.comfyui-workflow-templates-media-image.dist
- python314Packages.comfyui-workflow-templates-media-other
- python314Packages.comfyui-workflow-templates-media-other.dist
- python314Packages.comfyui-workflow-templates-media-video
- python314Packages.comfyui-workflow-templates-media-video.dist
- python314Packages.comfyui-workflow-templates.dist
- python314Packages.spandrel
- python314Packages.spandrel.dist

---

Error logs: `aarch64-darwin`

python313Packages.comfy-aimdo
<pre>  to work with policies introduced by &lt;max&gt; or earlier.

CMake Error at /nix/store/ba8scm0c59vbzbnpsbi3qp3cnyfphz8p-cmake-4.3.4/share/cmake-4.3/Modules/ExternalProject/shared_internal_commands.cmake:928 (message):
  error: could not find git for clone of external_capstone
Call Stack (most recent call first):
  /nix/store/ba8scm0c59vbzbnpsbi3qp3cnyfphz8p-cmake-4.3.4/share/cmake-4.3/Modules/ExternalProject.cmake:3262 (_ep_add_download_command)
  CMakeLists.txt:7 (ExternalProject_Add)

-- Configuring incomplete, errors occurred!
make: Makefile: No such file or directory
make: *** No rule to make target &#x27;Makefile&#x27;.  Stop.
CMake Error at CMakeLists.txt:98 (file):
  file failed to open for reading (No such file or directory):

    /nix/build/nix-12403-1768635003/source/build/funchook-1.1.3-capstone/capstone-src/CMakeLists.txt

-- Configuring incomplete, errors occurred!</pre>

python314Packages.comfy-aimdo
<pre>  to work with policies introduced by &lt;max&gt; or earlier.

CMake Error at /nix/store/ba8scm0c59vbzbnpsbi3qp3cnyfphz8p-cmake-4.3.4/share/cmake-4.3/Modules/ExternalProject/shared_internal_commands.cmake:928 (message):
  error: could not find git for clone of external_capstone
Call Stack (most recent call first):
  /nix/store/ba8scm0c59vbzbnpsbi3qp3cnyfphz8p-cmake-4.3.4/share/cmake-4.3/Modules/ExternalProject.cmake:3262 (_ep_add_download_command)
  CMakeLists.txt:7 (ExternalProject_Add)

-- Configuring incomplete, errors occurred!
make: Makefile: No such file or directory
make: *** No rule to make target &#x27;Makefile&#x27;.  Stop.
CMake Error at CMakeLists.txt:98 (file):
  file failed to open for reading (No such file or directory):

    /nix/build/nix-12403-1768635000/source/build/funchook-1.1.3-capstone/capstone-src/CMakeLists.txt

-- Configuring incomplete, errors occurred!</pre>
