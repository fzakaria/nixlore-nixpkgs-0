From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.streetsidesoftware.code-spell-checker-german: 3.0.1 -> 3.0.2
Date: Thu, 12 Nov 2026 06:16:57 +0000
Message-ID: <587044.patch.db8ebbbb582e@nixpkgs.nixlore.dev>
In-Reply-To: <587044@nixpkgs.nixlore.dev>
References: <587044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587044/commits/db8ebbbb582e8ddb9c0a4d7e00e57170dd22d761
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../streetsidesoftware.code-spell-checker-german/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-german/default.nix b/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-german/default.nix
index 09a1b7fe3884..9b219ec5e480 100644
--- a/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-german/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/streetsidesoftware.code-spell-checker-german/default.nix
@@ -4,8 +4,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "code-spell-checker-german";
     publisher = "streetsidesoftware";
-    version = "3.0.1";
-    hash = "sha256-vc2DNiOm5zuwqVHyXnAH4j9+2V3X6qwqhBks9+pBOj8=";
+    version = "3.0.2";
+    hash = "sha256-oWTS5AwaqAzE9+OjX4XWjhqddcbLGstiYh8bE9COk3M=";
   };
   meta = {
     changelog = "https://marketplace.visualstudio.com/items/streetsidesoftware.code-spell-checker-german/changelog";
