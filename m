From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.batisteo.vscode-django: 1.15.0 -> 1.19.0
Date: Sat, 21 Nov 2026 22:22:16 +0000
Message-ID: <591504.patch.a5f1e19336d5@nixpkgs.nixlore.dev>
In-Reply-To: <591504@nixpkgs.nixlore.dev>
References: <591504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591504/commits/a5f1e19336d5dab13794a806475a399f7c8a0a4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 5b758c3bfe0c..5f495312081a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -517,8 +517,8 @@ let
         mktplcRef = {
           publisher = "batisteo";
           name = "vscode-django";
-          version = "1.15.0";
-          hash = "sha256-WBZsZNcq9OY30uaksfcRmCvHcugemMhsJ6d6/IncR5s=";
+          version = "1.19.0";
+          hash = "sha256-30Qxj5HPHNHJa0+3PHArlotuoKVWD4SfrIDtYQa9Nyk=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/batisteo.vscode-django/changelog";
