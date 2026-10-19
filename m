From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.coder.coder-remote: 1.16.4 -> 1.18.4
Date: Mon, 19 Oct 2026 14:28:10 +0000
Message-ID: <576017.patch.a53e6c45169d@nixpkgs.nixlore.dev>
In-Reply-To: <576017@nixpkgs.nixlore.dev>
References: <576017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576017/commits/a53e6c45169d1ec45038129caa491839bf29dac1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 513656670ffe..56a7913eafd5 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1010,8 +1010,8 @@ let
         mktplcRef = {
           name = "coder-remote";
           publisher = "coder";
-          version = "1.16.4";
-          hash = "sha256-uQrtTY+iKljPuRhH5Jg4Aro3pZKm3z4xtcWNTclyn/w=";
+          version = "1.18.4";
+          hash = "sha256-Eu0M3rIuPMtYnvJZ05r1Y0cJ1nDakTBLTmjzAQakQWE=";
         };
         meta = {
           description = "Extension for Visual Studio Code to open any Coder workspace in VS Code with a single click";
