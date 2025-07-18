From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Fri, 18 Jul 2025 09:50:45 +0000
Message-ID: <426325.patch.b13d48b61e88@nixpkgs.nixlore.dev>
In-Reply-To: <426325@nixpkgs.nixlore.dev>
References: <426325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426325/commits/b13d48b61e88a03bc20aba0807756d83bb68efd1
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |    1 +
 .../gnome/extensions/extensionRenames.nix     |    1 +
 .../desktops/gnome/extensions/extensions.json | 1374 +++++++++++------
 3 files changed, 861 insertions(+), 515 deletions(-)

[nixlore: this patch is 1693536 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/b13d48b61e88a03bc20aba0807756d83bb68efd1.patch
