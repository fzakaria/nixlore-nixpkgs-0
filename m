From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Wed, 06 Aug 2025 16:29:47 +0000
Message-ID: <431307.c3160826366@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3160826366
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#431307](https://github.com/NixOS/nixpkgs/pull/431307)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431307`

Logs: https://github.com/dmkhitaryan/nixpkgs-review-gha/actions/runs/16782408421

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- flameshot
- kdePackages.qt-color-widgets (qt6Packages.qt-color-widgets)
- libsForQt5.qt-color-widgets (plasma5Packages.qt-color-widgets)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- flameshot
- kdePackages.qt-color-widgets (qt6Packages.qt-color-widgets)
- libsForQt5.qt-color-widgets (plasma5Packages.qt-color-widgets)

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- kdePackages.qt-color-widgets (qt6Packages.qt-color-widgets)
- libsForQt5.qt-color-widgets (plasma5Packages.qt-color-widgets)

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- kdePackages.qt-color-widgets (qt6Packages.qt-color-widgets)
- libsForQt5.qt-color-widgets (plasma5Packages.qt-color-widgets)

`flameshot` doesn't build on Darwin supposedly due to `kguiaddons-6.16.0` being unsupported.
