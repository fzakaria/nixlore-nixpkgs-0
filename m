From: "tsrk." <tsrk@tsrk.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unofficial-homestuck-collection: upgrade Electron requirement to 14
Date: Tue, 16 Jun 2026 12:22:00 +0000
Message-ID: <532313.patch.a8a839ac228b@nixpkgs.nixlore.dev>
In-Reply-To: <532313@nixpkgs.nixlore.dev>
References: <532313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532313/commits/a8a839ac228bd68a25775fe23b5f9384eeb914a9
X-GitHub-Login: nixpkgs-ci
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/a8a839ac228bd68a25775fe23b5f9384eeb914a9.patch
