From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.stylelint.vscode-stylelint: 2.2.1 -> 3.0.0
Date: Sat, 07 Nov 2026 18:23:23 +0000
Message-ID: <584627.patch.bfb9ab907cd3@nixpkgs.nixlore.dev>
In-Reply-To: <584627@nixpkgs.nixlore.dev>
References: <584627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584627/commits/bfb9ab907cd39f945223b96d04c5410b956c95d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index ca74cd533988..bdb196242f73 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4596,8 +4596,8 @@ let
         mktplcRef = {
           name = "vscode-stylelint";
           publisher = "stylelint";
-          version = "2.2.1";
-          hash = "sha256-VnJ2OZe2KPo/QfZquxDZ3SMQncRWnAHBTTtfdJVBlpo=";
+          version = "3.0.0";
+          hash = "sha256-AZ2WvXGGgt6ARKhm1kiBe0pfkIlODrM+uUcRyBayvRA=";
         };
         meta = {
           description = "Official Stylelint extension for Visual Studio Code";
