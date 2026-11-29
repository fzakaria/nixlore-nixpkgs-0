From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.james-yu.latex-workshop: 10.20.0 -> 10.20.1
Date: Sun, 29 Nov 2026 23:26:20 +0000
Message-ID: <595289.patch.a0dafa1768bd@nixpkgs.nixlore.dev>
In-Reply-To: <595289@nixpkgs.nixlore.dev>
References: <595289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595289/commits/a0dafa1768bd9c85138579f90ede17590daee1a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/james-yu.latex-workshop/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/james-yu.latex-workshop/default.nix b/pkgs/applications/editors/vscode/extensions/james-yu.latex-workshop/default.nix
index abda72abbb7e..db679c567bcd 100644
--- a/pkgs/applications/editors/vscode/extensions/james-yu.latex-workshop/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/james-yu.latex-workshop/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "latex-workshop";
     publisher = "James-Yu";
-    version = "10.20.0";
-    hash = "sha256-GBl9ZY3ZglsxqW+eJd9cpo6HkAA54HerqCGMcat24fc=";
+    version = "10.20.1";
+    hash = "sha256-Ojl/qXmKQwIVq9e6L1km8XjbrFB9Nh7R7GD0e3D1a5A=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/James-Yu.latex-workshop/changelog";
