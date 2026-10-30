From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.quarto.quarto: 1.138.0 -> 1.139.0
Date: Fri, 30 Oct 2026 23:23:39 +0000
Message-ID: <581180.patch.b5d456cf32f2@nixpkgs.nixlore.dev>
In-Reply-To: <581180@nixpkgs.nixlore.dev>
References: <581180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581180/commits/b5d456cf32f299e7e5dcdf9ebccd3ae4dc042df5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/quarto.quarto/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix b/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
index f6b998567bac..7d797ec40731 100644
--- a/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "quarto";
     publisher = "quarto";
-    version = "1.138.0";
-    hash = "sha256-xwqs28ihgYnk7lPLjGQGwnG7ig2HLT9ZyCg1jiHpmR8=";
+    version = "1.139.0";
+    hash = "sha256-+BqGXFEaHGdNAg1yezCwz0mTZf4JCO4e2+tXnxFs8is=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/quarto.quarto/changelog";
