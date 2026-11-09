From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.rangav.vscode-thunder-client: 3.1.0 -> 3.2.4
Date: Mon, 09 Nov 2026 23:20:05 +0000
Message-ID: <585772.patch.feb25ce6dffe@nixpkgs.nixlore.dev>
In-Reply-To: <585772@nixpkgs.nixlore.dev>
References: <585772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585772/commits/feb25ce6dffeaca9596daed694f909f1005724c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/rangav.vscode-thunder-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
index 5392aeaca436..a298849cd617 100644
--- a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "vscode-thunder-client";
     publisher = "rangav";
-    version = "3.1.0";
-    hash = "sha256-jjDIUmW75oDAenbtTqqiXW6xyMieo24AXxUw4stG5Go=";
+    version = "3.2.4";
+    hash = "sha256-bFTnaGNo/DBFMI2wkc2DnBJBFfuVB2I2sn3Zx94TsR4=";
   };
 
   meta = {
