From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-toolsai.datawrangler: 1.24.2 -> 1.24.3
Date: Thu, 03 Dec 2026 23:00:15 +0000
Message-ID: <597247.patch.50d9c6d33613@nixpkgs.nixlore.dev>
In-Reply-To: <597247@nixpkgs.nixlore.dev>
References: <597247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597247/commits/50d9c6d33613bf0888cda64de411e6474c5b74aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 886827b00300..a7799473fa3d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3308,8 +3308,8 @@ let
         mktplcRef = {
           name = "datawrangler";
           publisher = "ms-toolsai";
-          version = "1.24.2";
-          hash = "sha256-mQGb+usJpu0v9FjtiW9srhljYFVzSVsO8REy3WHjnTI=";
+          version = "1.24.3";
+          hash = "sha256-FSzyd98dVOurS5oUqEMbbptBzo6YSh2YJndKW89/qrI=";
         };
 
         meta = {
