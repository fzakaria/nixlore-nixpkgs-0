From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.mshr-h.veriloghdl: 1.29.0 -> 1.29.1
Date: Sat, 21 Nov 2026 07:04:08 +0000
Message-ID: <591190.patch.46bc09b9a74d@nixpkgs.nixlore.dev>
In-Reply-To: <591190@nixpkgs.nixlore.dev>
References: <591190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591190/commits/46bc09b9a74d5e1c9821b80f66a53f5da747ac91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 5b758c3bfe0c..156dc524aee9 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3554,8 +3554,8 @@ let
         mktplcRef = {
           name = "veriloghdl";
           publisher = "mshr-h";
-          version = "1.29.0";
-          hash = "sha256-/VIAT9nnDG52Jzh+j0E038NSjoLCXZSVRSvGWXOeuuY=";
+          version = "1.29.1";
+          hash = "sha256-639KBGzVeekiR7wFtuL8/xT9a3+HA6dIo+IqHUS4ajI=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/mshr-h.VerilogHDL/changelog";
