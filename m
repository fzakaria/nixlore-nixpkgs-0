From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.rangav.vscode-thunder-client: 2.41.1 -> 2.41.3
Date: Mon, 14 Sep 2026 22:49:50 +0000
Message-ID: <563367.patch.f4213ec378af@nixpkgs.nixlore.dev>
In-Reply-To: <563367@nixpkgs.nixlore.dev>
References: <563367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563367/commits/f4213ec378afc85a41ccac42b43fa985e7bd3ca3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/rangav.vscode-thunder-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
index 61ae26c0b049..3c5b30f4f52b 100644
--- a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "vscode-thunder-client";
     publisher = "rangav";
-    version = "2.41.1";
-    hash = "sha256-BLR5z5KttJt1wQOqDVyPRRNagoBihAeEdbBnHps7yhg=";
+    version = "2.41.3";
+    hash = "sha256-bglCE7gW9maAWv1pBbSXKTttdmB0K0w/VotolcUrkH8=";
   };
 
   meta = {
