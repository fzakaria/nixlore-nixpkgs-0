From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: 4.4 -> 4.8; gtk2 -> gtk3
Date: Wed, 05 Aug 2026 14:05:43 +0000
Message-ID: <549378.c5192795206@nixpkgs.nixlore.dev>
In-Reply-To: <549378@nixpkgs.nixlore.dev>
References: <549378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549378#issuecomment-5192795206
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 549378`
Commit: [`b5f84b599def24fc1ddae7898acdae8d02930293`](https://github.com/NixOS/nixpkgs/commit/b5f84b599def24fc1ddae7898acdae8d02930293) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5f84b599def24fc1ddae7898acdae8d02930293..pull/549378/head))
Merge: [`46e12d127fc50ed7282674ac6d5e0aa32b3ff025`](https://github.com/NixOS/nixpkgs/commit/46e12d127fc50ed7282674ac6d5e0aa32b3ff025)

Triggered by @sikmir (688044)
Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/31010652755/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- ddrescueview
- transgui
:white_check_mark: 13 packages built:

- cudatext (cudatext-qt)
- cudatext-gtk
- doublecmd
- goverlay
- kdePackages.libqtpas (qt6Packages.libqtpas)
- lazarus
- lazarus-qt5
- lazarus-qt6
- lazpaint
- libsForQt5.libqtpas
- pascube
- peazip
- tomboy-ng

---
### `aarch64-linux`
:x: 1 package failed to build:

- ddrescueview
:white_check_mark: 11 packages built:

- cudatext (cudatext-qt)
- cudatext-gtk
- doublecmd
- kdePackages.libqtpas (qt6Packages.libqtpas)
- lazarus
- lazarus-qt5
- lazarus-qt6
- lazpaint
- libsForQt5.libqtpas
- peazip
- tomboy-ng

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
