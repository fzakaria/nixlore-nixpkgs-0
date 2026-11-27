From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.cweijan.vscode-database-client2: 9.0.2 -> 9.0.3
Date: Fri, 27 Nov 2026 10:14:31 +0000
Message-ID: <594050.patch.9f8bff9729c0@nixpkgs.nixlore.dev>
In-Reply-To: <594050@nixpkgs.nixlore.dev>
References: <594050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594050/commits/9f8bff9729c0928c42555fea09f7e495a10a06e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b5c00ed6955e..eef8ccf2b337 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1148,8 +1148,8 @@ let
         mktplcRef = {
           name = "vscode-database-client2";
           publisher = "cweijan";
-          version = "9.0.2";
-          hash = "sha256-RCjtYpGDEjFkKvTspvgopccNVvMt1imeAGHZYRsle/Q=";
+          version = "9.0.3";
+          hash = "sha256-7c20tzYlWmwsW5l8/VN/UP2bf8jUJfe32dIdS0sdFVQ=";
         };
         meta = {
           description = "Database Client For Visual Studio Code";
