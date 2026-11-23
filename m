From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.leanprover.lean4: 0.0.240 -> 0.0.244
Date: Mon, 23 Nov 2026 16:50:30 +0000
Message-ID: <592187.patch.1be41a085066@nixpkgs.nixlore.dev>
In-Reply-To: <592187@nixpkgs.nixlore.dev>
References: <592187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592187/commits/1be41a0850668ba0b9cb12bdf9ac57126365af34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/leanprover.lean4/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
index 61a0e004cdc8..ef7323ea7e0d 100644
--- a/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "lean4";
     publisher = "leanprover";
-    version = "0.0.240";
-    hash = "sha256-ixkQoXTHsHRB6wf5vmkJ0p8i1NrNyM6U595NY1CvbBE=";
+    version = "0.0.244";
+    hash = "sha256-cYcaU0qZ39f+2UIBzr2naphHW7IGx0DAj1ZXJGSOH1A=";
   };
 
   meta = {
