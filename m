From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.hediet.vscode-drawio: 1.18.0 -> 1.23.0
Date: Sun, 29 Nov 2026 20:52:27 +0000
Message-ID: <595218.patch.5e0265cdfd3c@nixpkgs.nixlore.dev>
In-Reply-To: <595218@nixpkgs.nixlore.dev>
References: <595218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595218/commits/5e0265cdfd3c38f6f7d5b265c3a5ec6fcf5b12ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 850b68f90162..bb7d425b9b37 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2231,8 +2231,8 @@ let
         mktplcRef = {
           name = "vscode-drawio";
           publisher = "hediet";
-          version = "1.18.0";
-          hash = "sha256-vP9nr3xdBGTzm0RXWkkl50qlt0iUGIa58VCgG3l/ctc=";
+          version = "1.23.0";
+          hash = "sha256-la+3AhO2AKCciVR3AvVJriPTM3Hn3bQ6Nh69wMomytc=";
         };
         meta = {
           description = "This unofficial extension integrates Draw.io into VS Code";
