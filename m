From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Sat, 07 Feb 2026 14:02:14 +0000
Message-ID: <487971.patch.e4b05168e7d4@nixpkgs.nixlore.dev>
In-Reply-To: <487971@nixpkgs.nixlore.dev>
References: <487971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487971/commits/e4b05168e7d4fdfaebb05ea08ad65f26c182f2b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 49a2635eaaee69b2c89301be953a6f63e2ddeb86)
---
 .../desktops/gnome/extensions/collisions.json |    4 +-
 .../desktops/gnome/extensions/extensions.json | 1461 ++++++++++-------
 2 files changed, 896 insertions(+), 569 deletions(-)

[nixlore: this patch is 1758944 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/e4b05168e7d4fdfaebb05ea08ad65f26c182f2b9.patch
