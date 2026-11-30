From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-vscode-remote.remote-containers: 0.469.0 -> 0.486.0
Date: Mon, 30 Nov 2026 05:21:26 +0000
Message-ID: <595387.patch.59c742a1958d@nixpkgs.nixlore.dev>
In-Reply-To: <595387@nixpkgs.nixlore.dev>
References: <595387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595387/commits/59c742a1958d6535059949078bb8550dc6a41a93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 75f7a8d276e5..50105e0e1eb8 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3495,8 +3495,8 @@ let
         mktplcRef = {
           name = "remote-containers";
           publisher = "ms-vscode-remote";
-          version = "0.469.0";
-          hash = "sha256-kvmQlazS+Zuubx67b8kvy4P8U3b5WQqRd/GCxW+0gsI=";
+          version = "0.486.0";
+          hash = "sha256-ZyG35vmDfGRq/MyGSFJt+NmyI2iPX752mG/UD1Hj2n0=";
         };
         meta = {
           description = "Open any folder or repository inside a Docker container";
