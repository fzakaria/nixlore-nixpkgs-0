From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmspack: 0.11alpha -> 0.12alpha
Date: Fri, 04 Dec 2026 11:08:45 +0000
Message-ID: <597460.c7409695783@nixpkgs.nixlore.dev>
In-Reply-To: <597460@nixpkgs.nixlore.dev>
References: <597460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597460#issuecomment-7409695783
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --skip-package-regex (libreoffice.*|collabora-.*|convertx|gotenberg|lomiri\.lomiri-docviewer-app|paperwork|python31[34]Packages\.paperwork-.*|unoconv)`
Commit: `73331149756b47150162141d11a16fd09cafd0b8`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- mobsf

  ✅ 18 packages built:

- clamav
- rizinPlugins.jsdec (cutterPlugins.jsdec)
- clamtk
- cutter
- cutterPlugins.rz-ghidra
- libmspack
- miktex
- evolution-ews
- evolutionWithPlugins
- open-vm-tools-headless
- python313Packages.rzpipe
- open-vm-tools
- python314Packages.rzpipe
- rizin
- rizinPlugins.rz-ghidra
- quark-engine
- jadx
- apkleaks

Not built: the LibreOffice-based dependents (`libreoffice*`, `collabora-desktop`, `collabora-online`, `convertx`, `gotenberg`, `lomiri.lomiri-docviewer-app`, `paperwork`, `python313Packages.paperwork-*`, `python314Packages.paperwork-*`, `unoconv`) were excluded because of their build size.

Assisted by Claude Code (Claude Opus 5.5).
