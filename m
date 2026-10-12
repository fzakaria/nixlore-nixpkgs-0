From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ufo5260987423.magic-scheme: 0.0.16 -> 0.0.17
Date: Mon, 12 Oct 2026 10:40:25 +0000
Message-ID: <573145.patch.29cb427077e2@nixpkgs.nixlore.dev>
In-Reply-To: <573145@nixpkgs.nixlore.dev>
References: <573145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573145/commits/29cb427077e269de1163df5f606343dd957a3872
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ufo5260987423.magic-scheme/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix b/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix
index e5b8b7bb5dec..edac958c425a 100644
--- a/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix
@@ -12,8 +12,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "ufo5260987423";
     name = "magic-scheme";
-    version = "0.0.16";
-    hash = "sha256-ru7/AkbJi7Ogt/VZ6n2nDesvctv0UcyliEUKVWLp1/Q=";
+    version = "0.0.17";
+    hash = "sha256-pG1TfSXdpGXrS3SG28k/p3p2/kkUezhzAqRePp6k4wA=";
   };
 
   postInstall = ''
