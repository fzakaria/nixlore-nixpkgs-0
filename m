From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] vscode-extensions.shd101wyy.markdown-preview-enhanced: 0.8.41 -> 0.8.42
Date: Thu, 05 Feb 2026 16:53:03 +0000
Message-ID: <487343.patch.0d3bc378447f@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/0d3bc378447f026780dfcf83bcf3380ebc33ba35
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 850b68f90162..d51ee2eaabc8 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4347,8 +4347,8 @@ let
         mktplcRef = {
           publisher = "shd101wyy";
           name = "markdown-preview-enhanced";
-          version = "0.8.41";
-          hash = "sha256-IDgLFS7UlpAtXyiRbUKpnuFz6OKRIZm866o4OXfenRQ=";
+          version = "0.8.42";
+          hash = "sha256-BYPS63yhKe8WxzgZPO17DBFZvErvRqRI7GA3QCIe/PI=";
         };
         meta = {
           description = "Provides a live preview of markdown using either markdown-it or pandoc";
