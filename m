From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.arktypeio.arkdark: 6.6.1 -> 6.6.2
Date: Sun, 06 Dec 2026 15:53:32 +0000
Message-ID: <598352.patch.1699177e24eb@nixpkgs.nixlore.dev>
In-Reply-To: <598352@nixpkgs.nixlore.dev>
References: <598352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598352/commits/1699177e24eb845516e3ec1d958c44f3f444b523
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2c3eb26ca074c558b2a72c0e3be829eacdae159)
---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b5c00ed6955e..59b265e7cd30 100644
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
