From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.reditorsupport.r-syntax: 0.1.3 -> 0.1.4
Date: Sun, 15 Mar 2026 04:19:17 +0000
Message-ID: <499985.patch.a34f62bd63e3@nixpkgs.nixlore.dev>
In-Reply-To: <499985@nixpkgs.nixlore.dev>
References: <499985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499985/commits/a34f62bd63e33337954cd09ba26b0aef4783d7ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/reditorsupport.r-syntax/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r-syntax/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r-syntax/default.nix
index bd024aed190a..96b21f0888ff 100644
--- a/pkgs/applications/editors/vscode/extensions/reditorsupport.r-syntax/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/reditorsupport.r-syntax/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "r-syntax";
     publisher = "REditorSupport";
-    version = "0.1.3";
-    hash = "sha256-grkfkmyERVUkB8kSH+NPd2Mv4WF/h/obw8ebmxPx5zU=";
+    version = "0.1.4";
+    hash = "sha256-7MX01miPbiOfnxXaCMg0yAKHXsBcwRUYuiU9yTzMGIQ=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/REditorSupport.r-syntax/changelog";
