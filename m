From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_vscode-extensions.ndonfris.fish-lsp_0.1.14_?= =?utf-8?q?=E2=86=92_0.1.15?=
Date: Tue, 30 Sep 2025 00:42:00 +0000
Message-ID: <447353.patch.cac8cead5fe0@nixpkgs.nixlore.dev>
In-Reply-To: <447353@nixpkgs.nixlore.dev>
References: <447353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447353/commits/cac8cead5fe02d1a1b69fa564d8d2e2bbfe990c7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/ndonfris.fish-lsp/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ndonfris.fish-lsp/default.nix b/pkgs/applications/editors/vscode/extensions/ndonfris.fish-lsp/default.nix
index 331cb3624005..c140c36cd650 100644
--- a/pkgs/applications/editors/vscode/extensions/ndonfris.fish-lsp/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ndonfris.fish-lsp/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "ndonfris";
     name = "fish-lsp";
-    version = "0.1.14";
-    hash = "sha256-1OUVZJ5TTeR2nChRPSU5ViLAaUAovtqOk9kq408iW84=";
+    version = "0.1.15";
+    hash = "sha256-Jd9EdsDgXOf47NaN4+o2AGiuqYJ8QJ9cw+4W/+OFkq8=";
   };
 
   meta = {
