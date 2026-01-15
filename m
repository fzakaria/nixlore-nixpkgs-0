From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/99] vscode-extensions.ms-python.black-formatter: 2025.2.0 -> 2026.4.0
Date: Thu, 15 Jan 2026 23:04:29 +0000
Message-ID: <480510.patch.794566dbd96a@nixpkgs.nixlore.dev>
In-Reply-To: <480510@nixpkgs.nixlore.dev>
References: <480510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480510/commits/794566dbd96a2d6b20c53d7065741f7067bf70cd
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-python.black-formatter/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.black-formatter/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.black-formatter/default.nix
index 867d56588186..4b9f0d6033c6 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.black-formatter/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.black-formatter/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "ms-python";
     name = "black-formatter";
-    version = "2025.2.0";
-    hash = "sha256-EPtxcp42KunVwVdT/xhVzuwvQ+5VswGNnOZpYXZOP04=";
+    version = "2026.4.0";
+    hash = "sha256-lt/68RWEpoBFTBWEsSSb/KL6BRmdt8mELBA1ypb5Pm0=";
   };
 
   meta = {
