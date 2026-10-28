From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.rangav.vscode-thunder-client: 2.41.7 -> 3.1.0
Date: Wed, 28 Oct 2026 21:05:41 +0000
Message-ID: <580231.patch.85fd99e8da76@nixpkgs.nixlore.dev>
In-Reply-To: <580231@nixpkgs.nixlore.dev>
References: <580231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580231/commits/85fd99e8da764f84f6badaf7d16d27f92dbe3587
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/rangav.vscode-thunder-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
index 0dc43485e722..5392aeaca436 100644
--- a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "vscode-thunder-client";
     publisher = "rangav";
-    version = "2.41.7";
-    hash = "sha256-UBkETeaIBhAI3kMNpzsXCZ/Vqlxg8XziMyg4yWM4EGk=";
+    version = "3.1.0";
+    hash = "sha256-jjDIUmW75oDAenbtTqqiXW6xyMieo24AXxUw4stG5Go=";
   };
 
   meta = {
