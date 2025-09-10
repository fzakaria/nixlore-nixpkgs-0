From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] anytype: add kira-bruneau as maintainer
Date: Wed, 10 Sep 2025 12:37:37 +0000
Message-ID: <441753.patch.bc25cc26d4c0@nixpkgs.nixlore.dev>
In-Reply-To: <441753@nixpkgs.nixlore.dev>
References: <441753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441753/commits/bc25cc26d4c06ae65e17d83e2636cf8f936c9d92
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d858859e99415680db371c2e074f5eadb81bc04)
---
 pkgs/by-name/an/anytype/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index 7f82c9f1295c..27c852a664cf 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -127,6 +127,7 @@ buildNpmPackage {
       running-grass
       autrimpo
       adda
+      kira-bruneau
     ];
     platforms = [
       "x86_64-linux"
