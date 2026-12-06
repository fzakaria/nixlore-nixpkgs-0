From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.arktypeio.arkdark: 6.6.1 -> 6.6.2
Date: Sun, 06 Dec 2026 01:42:18 +0000
Message-ID: <598166.patch.b2c3eb26ca07@nixpkgs.nixlore.dev>
In-Reply-To: <598166@nixpkgs.nixlore.dev>
References: <598166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598166/commits/b2c3eb26ca074c558b2a72c0e3be829eacdae159
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f87e2c80e57c..3411c05434e8 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -365,8 +365,8 @@ let
         mktplcRef = {
           publisher = "arktypeio";
           name = "arkdark";
-          version = "6.6.1";
-          hash = "sha256-+jTZeGkJkWeOQONXup9Bbfe6FGHQwDD4Cn6POLddUPE=";
+          version = "6.6.2";
+          hash = "sha256-WHFIK6Fd1LkYq3p4zxUTDdIGx78cccDjIp0AZqU1PPI=";
         };
         meta = {
           description = "Syntax highlighting and inline errors for ArkType";
