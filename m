From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.rangav.vscode-thunder-client: 2.41.3 -> 2.41.5
Date: Mon, 05 Oct 2026 14:32:36 +0000
Message-ID: <570536.patch.2be9a7fccd00@nixpkgs.nixlore.dev>
In-Reply-To: <570536@nixpkgs.nixlore.dev>
References: <570536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570536/commits/2be9a7fccd00c93a52e674e8aef5c305f765c470
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/rangav.vscode-thunder-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
index 3c5b30f4f52b..3c6111f481eb 100644
--- a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "vscode-thunder-client";
     publisher = "rangav";
-    version = "2.41.3";
-    hash = "sha256-bglCE7gW9maAWv1pBbSXKTttdmB0K0w/VotolcUrkH8=";
+    version = "2.41.5";
+    hash = "sha256-sP4H1pqXyRsHaQvhtV4BkYK5mgL5zKv/eQWDvv/RLls=";
   };
 
   meta = {
