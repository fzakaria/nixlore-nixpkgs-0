From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.firsttris.vscode-jest-runner: 0.4.151 -> 0.4.152
Date: Sun, 06 Dec 2026 08:25:00 +0000
Message-ID: <598249.patch.845d08263dd4@nixpkgs.nixlore.dev>
In-Reply-To: <598249@nixpkgs.nixlore.dev>
References: <598249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598249/commits/845d08263dd4b434d62ac1cc7201b439f6ecda51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f87e2c80e57c..23e3674259dc 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1763,8 +1763,8 @@ let
         mktplcRef = {
           name = "vscode-jest-runner";
           publisher = "firsttris";
-          version = "0.4.151";
-          hash = "sha256-5r1TRPf0ONr/csRywlQy0UV5jf1arsHq0EJh1RRx1Pc=";
+          version = "0.4.152";
+          hash = "sha256-aMbVCJSI8KCpKQwyRL+kmn/LiCElGnlBZgdre3XzepA=";
         };
         meta = {
           description = "Simple way to run or debug a single (or multiple) tests from context-menu";
