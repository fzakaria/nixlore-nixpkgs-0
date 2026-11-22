From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.flake8: 2026.6.0 -> 2026.8.0
Date: Sun, 22 Nov 2026 04:57:06 +0000
Message-ID: <591593.patch.1346f0a5f5c4@nixpkgs.nixlore.dev>
In-Reply-To: <591593@nixpkgs.nixlore.dev>
References: <591593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591593/commits/1346f0a5f5c4c22a89d1cfcde6102366fd1c867d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/ms-python.flake8/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.flake8/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.flake8/default.nix
index 272cfbb11de3..204876e10d8f 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.flake8/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.flake8/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "ms-python";
     name = "flake8";
-    version = "2026.6.0";
-    hash = "sha256-n++DEjZsNY3YkvldyWuk3dCYgFbIxqMOun42lWEHGog=";
+    version = "2026.8.0";
+    hash = "sha256-o5dbW1ti4K7kE4/G1FOaCIejcBBO8NvPyyfgbYMf5ww=";
   };
 
   meta = {
