From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.samuelcolvin.jinjahtml: 0.20.0 -> 0.21.0
Date: Sat, 21 Nov 2026 07:33:41 +0000
Message-ID: <591194.patch.156505e6a564@nixpkgs.nixlore.dev>
In-Reply-To: <591194@nixpkgs.nixlore.dev>
References: <591194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591194/commits/156505e6a56462308384382333c650531d2c517a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 5b758c3bfe0c..23e32872dbaa 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4201,8 +4201,8 @@ let
         mktplcRef = {
           name = "jinjahtml";
           publisher = "samuelcolvin";
-          version = "0.20.0";
-          sha256 = "c000cbdc090b7d3d8df62a3c87a5d881c78aca5b490b3e591d9841d788a9aa93";
+          version = "0.21.0";
+          sha256 = "sha256-CNMXd3HLrViQSVtqKTGlbQUnti1VRvNl1ni+ZTp1534=";
         };
         meta = {
           description = "Syntax highlighting for jinja(2) including HTML, Markdown, YAML, Ruby and LaTeX templates";
