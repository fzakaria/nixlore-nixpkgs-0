From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.svelte.svelte-vscode: 110.3.2 -> 110.3.4
Date: Tue, 08 Dec 2026 23:50:56 +0000
Message-ID: <599641.patch.2bda505390c6@nixpkgs.nixlore.dev>
In-Reply-To: <599641@nixpkgs.nixlore.dev>
References: <599641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599641/commits/2bda505390c6111d7d915a0792a3835d802b472c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 850b68f90162..702fa10222c4 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4657,8 +4657,8 @@ let
         mktplcRef = {
           name = "svelte-vscode";
           publisher = "svelte";
-          version = "110.3.2";
-          hash = "sha256-l8tPeijqo7YUay2OqV6r5VPVNRPLxnyKDeVWhxsfvA8=";
+          version = "110.3.4";
+          hash = "sha256-tik0YUC73KK689dA+JVwTlDKw8yJBJZ0cOpGYA9/ALc=";
         };
         meta = {
           changelog = "https://github.com/sveltejs/language-tools/releases";
