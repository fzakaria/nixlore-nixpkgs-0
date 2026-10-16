From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.rangav.vscode-thunder-client: 2.41.5 -> 2.41.7
Date: Fri, 16 Oct 2026 17:07:13 +0000
Message-ID: <574913.patch.3b9ec7bed640@nixpkgs.nixlore.dev>
In-Reply-To: <574913@nixpkgs.nixlore.dev>
References: <574913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574913/commits/3b9ec7bed640d8933d546de66f8a834847e61788
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/rangav.vscode-thunder-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
index 3c6111f481eb..0dc43485e722 100644
--- a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "vscode-thunder-client";
     publisher = "rangav";
-    version = "2.41.5";
-    hash = "sha256-sP4H1pqXyRsHaQvhtV4BkYK5mgL5zKv/eQWDvv/RLls=";
+    version = "2.41.7";
+    hash = "sha256-UBkETeaIBhAI3kMNpzsXCZ/Vqlxg8XziMyg4yWM4EGk=";
   };
 
   meta = {
