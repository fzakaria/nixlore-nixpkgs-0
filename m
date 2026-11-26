From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.gitlab.gitlab-workflow: 7.3.5 -> 7.10.5
Date: Thu, 26 Nov 2026 20:17:28 +0000
Message-ID: <593814.patch.35841625089d@nixpkgs.nixlore.dev>
In-Reply-To: <593814@nixpkgs.nixlore.dev>
References: <593814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593814/commits/35841625089d5d3d39235c1f9f3e0a546332296f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 222f41ea64a1..7a95e7ad7923 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2034,8 +2034,8 @@ let
         mktplcRef = {
           name = "gitlab-workflow";
           publisher = "gitlab";
-          version = "7.3.5";
-          hash = "sha256-bNrGfkwbVhZAnxODW/ePnXQXcl2vHiCRAynYP5eyjrE=";
+          version = "7.10.5";
+          hash = "sha256-a5g6g5lGnIDgLO+XzGOELDovRVaYUnra596CgdB5hvQ=";
         };
         meta = {
           description = "GitLab extension for Visual Studio Code";
