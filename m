From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] _1password-gui: add maintainer iedame
Date: Fri, 24 Oct 2025 05:05:10 +0000
Message-ID: <455123.patch.5fb09fe30f1b@nixpkgs.nixlore.dev>
In-Reply-To: <455123@nixpkgs.nixlore.dev>
References: <455123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455123/commits/5fb09fe30f1bed054b2a2e084b930d3356e0c016
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-gui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/_1/_1password-gui/package.nix b/pkgs/by-name/_1/_1password-gui/package.nix
index f942a934d246..5d16e783a215 100644
--- a/pkgs/by-name/_1/_1password-gui/package.nix
+++ b/pkgs/by-name/_1/_1password-gui/package.nix
@@ -35,6 +35,7 @@ let
       timstott
       sebtm
       bdd
+      iedame
     ];
     platforms = [
       "x86_64-linux"
