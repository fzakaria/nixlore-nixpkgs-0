From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.vscode-python-envs: 1.33.2026051501 -> 1.36.0
Date: Sun, 14 Jun 2026 05:44:04 +0000
Message-ID: <531561.patch.78454a1a5208@nixpkgs.nixlore.dev>
In-Reply-To: <531561@nixpkgs.nixlore.dev>
References: <531561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531561/commits/78454a1a520841a72661ce5f227965c9a0f80690
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/ms-python.vscode-python-envs/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
index a0b49680da49..3f33b5f5fc0f 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "vscode-python-envs";
     publisher = "ms-python";
-    version = "1.33.2026051501";
-    hash = "sha256-V5anlwzLt0V08HsO6TCBIUPD3VPhyohg7YnSc/1++GE=";
+    version = "1.36.0";
+    hash = "sha256-oIVnHF554bz8ndSD8rRPFbWIS0EHqInXfIc6uGkd1KY=";
   };
 
   meta = {
