From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.biomejs.biome: 2026.6.181955 -> 2026.7.60717
Date: Tue, 07 Jul 2026 16:35:16 +0000
Message-ID: <539329.patch.12c92e5c7ed2@nixpkgs.nixlore.dev>
In-Reply-To: <539329@nixpkgs.nixlore.dev>
References: <539329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539329/commits/12c92e5c7ed2c3dd5a9491eab68ba0a9e8283a9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/biomejs.biome/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix b/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
index 0d9d9b62839a..a407bdb61ff4 100644
--- a/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/biomejs.biome/default.nix
@@ -11,8 +11,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "biome";
     publisher = "biomejs";
-    version = "2026.6.181955";
-    hash = "sha256-6FRrVKDY+E9wuqgeNKArgGn4PDp5ViJsdCPjjwBGbGI=";
+    version = "2026.7.60717";
+    hash = "sha256-GXvmC0vn3rImuGx7Jz5UdEijamH8+FN6Q43Z3KPbAbA=";
   };
 
   postInstall = ''
