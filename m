From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.yoshi47.selection-path-copier: 1.5.0 -> 1.6.0
Date: Thu, 16 Jul 2026 10:12:18 +0000
Message-ID: <542522.patch.ec074b033367@nixpkgs.nixlore.dev>
In-Reply-To: <542522@nixpkgs.nixlore.dev>
References: <542522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542522/commits/ec074b03336784bb5dc91bef6255e872a768ae7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/yoshi47.selection-path-copier/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/yoshi47.selection-path-copier/default.nix b/pkgs/applications/editors/vscode/extensions/yoshi47.selection-path-copier/default.nix
index a309d6d7ddc9..8933fcac2d30 100644
--- a/pkgs/applications/editors/vscode/extensions/yoshi47.selection-path-copier/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/yoshi47.selection-path-copier/default.nix
@@ -8,8 +8,8 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
   mktplcRef = {
     publisher = "yoshi47";
     name = "selection-path-copier";
-    version = "1.5.0";
-    hash = "sha256-ip8dsU8B2vghINPSftvfC5OtM0bjIP0V3JAMt5skmdg=";
+    version = "1.6.0";
+    hash = "sha256-KnV9WariqK3GMjoQARtamxriBkL0Pi9y7+fhfwObCWE=";
   };
   meta = {
     description = "Copy file paths with line numbers, code snippets, and GitHub permalinks in multiple formats";
