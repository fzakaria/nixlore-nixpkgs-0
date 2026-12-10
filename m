From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] dbus: 1.16.4 -> 1.16.6
Date: Thu, 10 Dec 2026 17:54:31 +0000
Message-ID: <600426.c7595292665@nixpkgs.nixlore.dev>
In-Reply-To: <600426@nixpkgs.nixlore.dev>
References: <600426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600426#issuecomment-7595292665
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600426 --package python3Packages.jeepney --package libsecret --package dbus --package xdg-desktop-portal --package python3Packages.dbus-fast --package cups --package tinysparql --package polkit`
Commit: `e4e6019bd3890fa56b6d7684a18f4e73b52ae14f`

---
### `x86_64-linux`

  ❌ 8 packages failed to build:

- dbus
- cups
- polkit
- libsecret
- tinysparql
- python3Packages.dbus-fast
- python3Packages.jeepney
- xdg-desktop-portal

---
### `aarch64-linux`

  ❌ 8 packages failed to build:

- cups
- dbus
- polkit
- python3Packages.jeepney
- tinysparql
- libsecret
- python3Packages.dbus-fast
- xdg-desktop-portal
