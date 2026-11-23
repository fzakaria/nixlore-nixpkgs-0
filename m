From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.black-formatter: 2026.6.0 -> 2026.8.0
Date: Mon, 23 Nov 2026 01:36:13 +0000
Message-ID: <591931.patch.364da7a7eef8@nixpkgs.nixlore.dev>
In-Reply-To: <591931@nixpkgs.nixlore.dev>
References: <591931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591931/commits/364da7a7eef8bc36cc0e9c7aa48181e8e088f6ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-python.black-formatter/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.black-formatter/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.black-formatter/default.nix
index 4d2fa6c14fea..82e68f6ac296 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.black-formatter/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.black-formatter/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "ms-python";
     name = "black-formatter";
-    version = "2026.6.0";
-    hash = "sha256-jTq5cpP3QwyAOF1VihAJA5ZYCpb3qbmeNIUPFr9Xph8=";
+    version = "2026.8.0";
+    hash = "sha256-k5LZwKZI4DOTp6cEgUwzU0SKj0amjZ3U40dXgR5Y03s=";
   };
 
   meta = {
