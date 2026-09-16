From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.quarto.quarto: 1.137.0 -> 1.138.0
Date: Wed, 16 Sep 2026 17:27:28 +0000
Message-ID: <563972.patch.9d20aec0710a@nixpkgs.nixlore.dev>
In-Reply-To: <563972@nixpkgs.nixlore.dev>
References: <563972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563972/commits/9d20aec0710a661f0d71ebcbf3288b35c8b6b758
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/quarto.quarto/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix b/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
index 14625d050318..f6b998567bac 100644
--- a/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "quarto";
     publisher = "quarto";
-    version = "1.137.0";
-    hash = "sha256-huXW4duf8MbilHPlYMyMPxMd+s0Gv9BejE20PxcYsjo=";
+    version = "1.138.0";
+    hash = "sha256-xwqs28ihgYnk7lPLjGQGwnG7ig2HLT9ZyCg1jiHpmR8=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/quarto.quarto/changelog";
