From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.biomejs.biome: 2026.8.190716 -> 2026.11.20920
Date: Sun, 25 Oct 2026 02:17:45 +0000
Message-ID: <578603.patch.010d51a432e4@nixpkgs.nixlore.dev>
In-Reply-To: <578603@nixpkgs.nixlore.dev>
References: <578603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578603/commits/010d51a432e4c08139b028b99ed10e895db0e3b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/biomejs.biome/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix b/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
index dc01ed64560a..d06b9bf9ed90 100644
--- a/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
@@ -11,8 +11,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "biome";
     publisher = "biomejs";
-    version = "2026.8.190716";
-    hash = "sha256-qd9/E1YkImondMzmRpjpO1uMvMAl30YFfi3rachDExs=";
+    version = "2026.11.20920";
+    hash = "sha256-XPaH1ej+EnlZ3WAyXu6LPdXOPaZ8lE+YTVLKpkkVpd8=";
   };
 
   postInstall = ''
