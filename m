From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.davidanson.vscode-markdownlint: 0.62.1 -> 0.63.1
Date: Thu, 26 Nov 2026 04:50:12 +0000
Message-ID: <593438.patch.4bd8c3579848@nixpkgs.nixlore.dev>
In-Reply-To: <593438@nixpkgs.nixlore.dev>
References: <593438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593438/commits/4bd8c35798484be66c0282acb6a50bc95c507d5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b5c00ed6955e..7537bb1b8433 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1246,8 +1246,8 @@ let
         mktplcRef = {
           name = "vscode-markdownlint";
           publisher = "DavidAnson";
-          version = "0.62.1";
-          hash = "sha256-zR0pWpxWTTxeAEfX49vlhaTPc2YZxcJCv62abriPtRg=";
+          version = "0.63.1";
+          hash = "sha256-VdfmWiEGmVbRsXQixj5BRYKB+Q2CnAldKsx0FEJieX0=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/DavidAnson.vscode-markdownlint/changelog";
