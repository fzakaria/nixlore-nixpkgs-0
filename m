From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.shd101wyy.markdown-preview-enhanced: 0.8.40 -> 0.8.41
Date: Sun, 29 Nov 2026 20:29:17 +0000
Message-ID: <595210.patch.928b2857f517@nixpkgs.nixlore.dev>
In-Reply-To: <595210@nixpkgs.nixlore.dev>
References: <595210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595210/commits/928b2857f5171d472c8f63e7ff2b15eefa0cbf4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 231ec6797ded..9d0c9c6ed824 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4347,8 +4347,8 @@ let
         mktplcRef = {
           publisher = "shd101wyy";
           name = "markdown-preview-enhanced";
-          version = "0.8.40";
-          hash = "sha256-HXlzzRVLm5C1Nh9+LWEa2cfakxdWtTARiMoIQFD0NAk=";
+          version = "0.8.41";
+          hash = "sha256-IDgLFS7UlpAtXyiRbUKpnuFz6OKRIZm866o4OXfenRQ=";
         };
         meta = {
           description = "Provides a live preview of markdown using either markdown-it or pandoc";
