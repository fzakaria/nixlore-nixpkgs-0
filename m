From: "tsrk." <tsrk@tsrk.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] unofficial-homestuck-collection: upgrade Electron requirement to 14
Date: Thu, 25 Jun 2026 11:08:12 +0000
Message-ID: <535248.patch.3d57a5f9f96d@nixpkgs.nixlore.dev>
In-Reply-To: <535248@nixpkgs.nixlore.dev>
References: <535248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535248/commits/3d57a5f9f96df3ad082e15d3c1f0a28149e4bccd
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: tsrk. <tsrk@tsrk.me>
(cherry picked from commit 7b38b2c0ded6b3f4068071432d2860b63c5dc82e)
---
 ...14-to-force-removal-of-remote-module.patch |    40 +
 .../package.nix                               |     8 +-
 .../unofficial-homestuck-collection/yarn.lock | 15326 ++++++++++++++++
 3 files changed, 15372 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/un/unofficial-homestuck-collection/0004-Upgrade-Electron-14-to-force-removal-of-remote-module.patch
 create mode 100644 pkgs/by-name/un/unofficial-homestuck-collection/yarn.lock

[nixlore: this patch is 711865 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/0004-Upgrade-Electron-14-to-force-removal-of-remote-module.patch b/pkgs/by-name/un/unofficial-homestuck-collection/0004-Upgrade-Electron-14-to-force-removal-of-remote-module.patch
diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/yarn.lock b/pkgs/by-name/un/unofficial-homestuck-collection/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/3d57a5f9f96df3ad082e15d3c1f0a28149e4bccd.patch
