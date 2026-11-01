From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.reditorsupport.r-syntax: 0.1.4 -> 0.1.5
Date: Sun, 01 Nov 2026 22:48:15 +0000
Message-ID: <581983.patch.7878a5c6bd9d@nixpkgs.nixlore.dev>
In-Reply-To: <581983@nixpkgs.nixlore.dev>
References: <581983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581983/commits/7878a5c6bd9d0ffe99d6ec7ac80c469d7bca64d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/reditorsupport.r-syntax/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r-syntax/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r-syntax/default.nix
index 96b21f0888ff..da1addb0a83b 100644
--- a/pkgs/applications/editors/vscode/extensions/reditorsupport.r-syntax/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/reditorsupport.r-syntax/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "r-syntax";
     publisher = "REditorSupport";
-    version = "0.1.4";
-    hash = "sha256-7MX01miPbiOfnxXaCMg0yAKHXsBcwRUYuiU9yTzMGIQ=";
+    version = "0.1.5";
+    hash = "sha256-sJLdYbUXDB+sCM0GHDSXcRjAB+qMrCepAywOlcylV54=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/REditorSupport.r-syntax/changelog";
