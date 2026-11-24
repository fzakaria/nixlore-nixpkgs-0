From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.discloud.discloud: 2.30.0 -> 2.30.1
Date: Tue, 24 Nov 2026 00:06:15 +0000
Message-ID: <592336.patch.3204b9dc791a@nixpkgs.nixlore.dev>
In-Reply-To: <592336@nixpkgs.nixlore.dev>
References: <592336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592336/commits/3204b9dc791a4a89a58ef5e9b795f51cd7c36fe6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b5c00ed6955e..c74940305ddb 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1349,8 +1349,8 @@ let
         mktplcRef = {
           publisher = "discloud";
           name = "discloud";
-          version = "2.30.0";
-          hash = "sha256-z3ZMVLjH2TEEKqcXCicsi+ErGlmPlYykHitiWRGWCjM=";
+          version = "2.30.1";
+          hash = "sha256-PGHr9R12SdlVBkhKVDh2otpfSgqX5JVWd87Xz0nu9ls=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/discloud.discloud/changelog";
