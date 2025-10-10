From: "wetrustinprize" <git@wetrustinprize.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode: added wetrustinprize as maintainer
Date: Fri, 10 Oct 2025 19:00:27 +0000
Message-ID: <450756.patch.2d78f5d8f6ba@nixpkgs.nixlore.dev>
In-Reply-To: <450756@nixpkgs.nixlore.dev>
References: <450756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450756/commits/2d78f5d8f6bab41cef9e40e91cf529ff29c50ebc
X-GitHub-Login: wetrustinprize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index a4529b5fb817..57f7e03d9012 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -116,6 +116,7 @@ callPackage ./generic.nix {
       bobby285271
       johnrtitor
       jefflabonte
+      wetrustinprize
     ];
     platforms = [
       "x86_64-linux"
