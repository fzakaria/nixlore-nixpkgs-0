From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Mon, 15 Dec 2025 21:25:00 +0000
Message-ID: <471156.patch.49a2635eaaee@nixpkgs.nixlore.dev>
In-Reply-To: <471156@nixpkgs.nixlore.dev>
References: <471156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471156/commits/49a2635eaaee69b2c89301be953a6f63e2ddeb86
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |    4 +-
 .../desktops/gnome/extensions/extensions.json | 1461 ++++++++++-------
 2 files changed, 896 insertions(+), 569 deletions(-)

[nixlore: this patch is 1758875 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/49a2635eaaee69b2c89301be953a6f63e2ddeb86.patch
