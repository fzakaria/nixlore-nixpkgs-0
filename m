From: "Mitchell Skaggs" <skaggsm333@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: update for 2026-11-10
Date: Wed, 11 Nov 2026 04:02:24 +0000
Message-ID: <586546.patch.93e163d495a0@nixpkgs.nixlore.dev>
In-Reply-To: <586546@nixpkgs.nixlore.dev>
References: <586546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586546/commits/93e163d495a07853cc59ae218d65f7d7e2c12059
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tom Hunze <dev@thunze.de>
---
 .../desktops/gnome/extensions/collisions.json |   11 +-
 .../printers_at_linux-man.org.patch           |   21 +-
 .../gnome/extensions/extensionRenames.nix     |    8 +
 .../desktops/gnome/extensions/extensions.json | 1373 +++++++++++------
 4 files changed, 955 insertions(+), 458 deletions(-)

[nixlore: this patch is 1799758 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/printers_at_linux-man.org.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/printers_at_linux-man.org.patch
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/93e163d495a07853cc59ae218d65f7d7e2c12059.patch
