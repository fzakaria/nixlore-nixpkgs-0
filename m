From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.databricks.databricks: 2.23.0 -> 3.2.0
Date: Sun, 29 Nov 2026 01:00:47 +0000
Message-ID: <594821.patch.4a12df363ec4@nixpkgs.nixlore.dev>
In-Reply-To: <594821@nixpkgs.nixlore.dev>
References: <594821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594821/commits/4a12df363ec4a37e2a16da5040ff9c51e5e9b364
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 1320bd884123..b789a8b9898a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1229,8 +1229,8 @@ let
         mktplcRef = {
           name = "databricks";
           publisher = "databricks";
-          version = "2.23.0";
-          hash = "sha256-La8SHPcApimxH/psQ0MSYoFqhUxJxoNsfJbpqOzoI0c=";
+          version = "3.2.0";
+          hash = "sha256-ofjB5NdNr4+//aYElcOHMEkMmtNgWFV+TD+x8R25hEw=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/databricks.databricks/changelog";
