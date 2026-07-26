From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvncserver: backport CVE-2026-32853 and CVE-2026-32854 fixes
Date: Sun, 26 Jul 2026 11:20:14 +0000
Message-ID: <545890.c5083248289@nixpkgs.nixlore.dev>
In-Reply-To: <545890@nixpkgs.nixlore.dev>
References: <545890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545890#issuecomment-5083248289
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545890`
Commit: [`2cd494ee4e0b6f0b4bb9e7f05df557a0ba06786d`](https://github.com/NixOS/nixpkgs/commit/2cd494ee4e0b6f0b4bb9e7f05df557a0ba06786d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cd494ee4e0b6f0b4bb9e7f05df557a0ba06786d..pull/545890/head))
Merge: [`8ae9d916400968ab16f54f8137d9c01fdf241351`](https://github.com/NixOS/nixpkgs/commit/8ae9d916400968ab16f54f8137d9c01fdf241351)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30199461621/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- blink-qt

  :white_check_mark: 19 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- cat9-wrapped
- durden-wrapped
- guacamole-server
- kdePackages.krdc
- kdePackages.krfb
- kmsvnc
- libvncserver
- multivnc
- obs-studio-plugins.obs-vnc
- pipeworld-wrapped
- prio-wrapped
- reframe
- remmina
- shoreline
- x11vnc
- xarcan

---
### `aarch64-linux`

  :x: 1 package failed to build:

- blink-qt

  :white_check_mark: 18 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- cat9-wrapped
- durden-wrapped
- kdePackages.krdc
- kdePackages.krfb
- kmsvnc
- libvncserver
- multivnc
- obs-studio-plugins.obs-vnc
- pipeworld-wrapped
- prio-wrapped
- reframe
- remmina
- shoreline
- x11vnc
- xarcan

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- libvncserver
- remmina
