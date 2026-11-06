From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.jdinhlife.gruvbox: 1.29.1 -> 1.29.2
Date: Fri, 06 Nov 2026 07:49:29 +0000
Message-ID: <583906.patch.ac26aa255f9f@nixpkgs.nixlore.dev>
In-Reply-To: <583906@nixpkgs.nixlore.dev>
References: <583906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583906/commits/ac26aa255f9fc0abde3eeadcb0f7b79ded330f34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 060abe4cfaa2..7efb59e25631 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2563,8 +2563,8 @@ let
         mktplcRef = {
           name = "gruvbox";
           publisher = "jdinhlife";
-          version = "1.29.1";
-          hash = "sha256-FGZx/R3hLgYlC2BdQkcJ+puQtgNYm2iPbJJJmjEzLS0=";
+          version = "1.29.2";
+          hash = "sha256-Rq4W+LosISUu4d7wf7djVI0VnX1kdLXKUB5BbGZQr+k=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/jdinhlife.gruvbox/changelog";
