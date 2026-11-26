From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.vscjava.vscode-gradle: 3.18.1 -> 3.19.0
Date: Thu, 26 Nov 2026 14:26:35 +0000
Message-ID: <593657.patch.d7c44cdd2a3d@nixpkgs.nixlore.dev>
In-Reply-To: <593657@nixpkgs.nixlore.dev>
References: <593657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593657/commits/d7c44cdd2a3d86615d4bd5b3d0c4215508a384f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b5c00ed6955e..60c8e2178bfd 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5188,8 +5188,8 @@ let
         mktplcRef = {
           name = "vscode-gradle";
           publisher = "vscjava";
-          version = "3.18.1";
-          hash = "sha256-S7uURc3q5atehOi2M6BDgf5olOiG5sAnxToQCb3WtO0=";
+          version = "3.19.0";
+          hash = "sha256-A4m0L7vXBf7Je72nvs2trQmfVq9doVcweaxoZHLnOH8=";
         };
 
         meta = {
