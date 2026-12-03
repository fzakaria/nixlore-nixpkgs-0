From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.quarto.quarto: 1.139.0 -> 1.140.0
Date: Thu, 03 Dec 2026 19:41:16 +0000
Message-ID: <597186.patch.350814a31769@nixpkgs.nixlore.dev>
In-Reply-To: <597186@nixpkgs.nixlore.dev>
References: <597186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597186/commits/350814a31769e1a0c6c18d96a5890f3d98a542b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/quarto.quarto/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix b/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
index 7d797ec40731..417f09051f9f 100644
--- a/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/quarto.quarto/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "quarto";
     publisher = "quarto";
-    version = "1.139.0";
-    hash = "sha256-+BqGXFEaHGdNAg1yezCwz0mTZf4JCO4e2+tXnxFs8is=";
+    version = "1.140.0";
+    hash = "sha256-BbZ3ukiQDbW4wtr9Spbk/xZUURepRbRV/BkWEtCD7SI=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/quarto.quarto/changelog";
