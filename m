From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.joshmu.periscope: 1.15.1 -> 1.16.1
Date: Sat, 07 Feb 2026 17:46:01 +0000
Message-ID: <488025.patch.ad2bed173938@nixpkgs.nixlore.dev>
In-Reply-To: <488025@nixpkgs.nixlore.dev>
References: <488025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488025/commits/ad2bed17393829b0d3a4b6870d2f9d83137a8601
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/joshmu.periscope/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/joshmu.periscope/default.nix b/pkgs/applications/editors/vscode/extensions/joshmu.periscope/default.nix
index d86d2c6c259f..67f0deb6bb02 100644
--- a/pkgs/applications/editors/vscode/extensions/joshmu.periscope/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/joshmu.periscope/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "periscope";
     publisher = "joshmu";
-    version = "1.15.1";
-    hash = "sha256-Ssa3qoookSa/JnmZl1AmlT48exAgd6pbwdzzsmTcEqs=";
+    version = "1.16.1";
+    hash = "sha256-gYfsY5ZwB4vTDplWW49o9EZITY74CfM1FOrCxJ7+g6U=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/joshmu.periscope/changelog";
