From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.rangav.vscode-thunder-client: 3.2.6 -> 3.2.7
Date: Wed, 02 Dec 2026 03:35:44 +0000
Message-ID: <596399.patch.f3bcd09e51e6@nixpkgs.nixlore.dev>
In-Reply-To: <596399@nixpkgs.nixlore.dev>
References: <596399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596399/commits/f3bcd09e51e6634a1ef80bbbcde9750970f6f83d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/rangav.vscode-thunder-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
index 25bb18ce2e70..a4c7d234cf90 100644
--- a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "vscode-thunder-client";
     publisher = "rangav";
-    version = "3.2.6";
-    hash = "sha256-afHGZYMVCwBQnqzmCTh5AONG466/duRz/A8YxnT3yaE=";
+    version = "3.2.7";
+    hash = "sha256-wFta4RyrQXFWg2LcMWzaEujoj9gT8iZdY3GDXmK3A/M=";
   };
 
   meta = {
