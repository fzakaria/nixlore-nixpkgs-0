From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ltex-plus.vscode-ltex-plus: 15.7.1 -> 16.0.0
Date: Fri, 27 Nov 2026 15:18:21 +0000
Message-ID: <594221.patch.3459b15dd6d4@nixpkgs.nixlore.dev>
In-Reply-To: <594221@nixpkgs.nixlore.dev>
References: <594221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594221/commits/3459b15dd6d4bb27f3c5b42e19f9cd23f927d1c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b5c00ed6955e..771bd4337d94 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2950,8 +2950,8 @@ let
         mktplcRef = {
           name = "vscode-ltex-plus";
           publisher = "ltex-plus";
-          version = "15.7.1";
-          hash = "sha256-wOwOD/rsUdwGJ24n6NkH1XY5Hf4T6LE34nFDOteubLY=";
+          version = "16.0.0";
+          hash = "sha256-O/dozoClhUTBMBIj3p1Lp8WurtCOQE6uYC1/9hktnwc=";
         };
         meta = {
           description = "VS Code extension for grammar/spell checking using LanguageTool with support for LaTeX, Markdown, and others";
