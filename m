From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud34.packages.apps.recognize: 12.0.0 -> 12.0.3
Date: Sat, 31 Oct 2026 21:29:02 +0000
Message-ID: <581547.patch.482e9a879c1d@nixpkgs.nixlore.dev>
In-Reply-To: <581547@nixpkgs.nixlore.dev>
References: <581547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581547/commits/482e9a879c1da8c6cfa369b711a77ccebed99a6f
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nextcloud/recognize/blob/v12.0.3/CHANGELOG.md

Diff: https://github.com/nextcloud/recognize/compare/v12.0.0...v12.0.3
---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index e5a10cdd6754..24f196bb7278 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -28,9 +28,9 @@ let
       modelHash = "sha256-Yx/NJwtD4ltETpkzlcadZsFKqEmMneoZaXiHVSB1WoE=";
     };
     "34" = {
-      version = "12.0.0";
-      appHash = "sha256-1TpfDRMmJ7d5MPp0iTr/RpZHAG7LDsXof9u35O3+5Mg=";
-      modelHash = "sha256-+ec7kRPyWPVTk2wgRKMOP5mdmSnpv9mZmiRicEDKD6A=";
+      version = "12.0.3";
+      appHash = "sha256-9T/MP1jPjlkvTyO8pm4yW9aA70CAht/RYtjTragxs3A=";
+      modelHash = "sha256-Owp6OBVDZyClp8nlVXNWncz4ZBFDZ7Gv38noUhBOW74=";
     };
     "35" = {
       version = "13.2.0";
