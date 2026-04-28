From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/42] actual-server: update changelog
Date: Tue, 28 Apr 2026 22:00:49 +0000
Message-ID: <514568.patch.200c579f3544@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/200c579f354491513352ae6944566dd01e6b4c66
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actual-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index 11a35fdd5227..b0bae728fdd7 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://actualbudget.org/docs/releases";
+    changelog = "https://actualbudget.org/docs/releases/";
     description = "Super fast privacy-focused app for managing your finances";
     homepage = "https://actualbudget.org/";
     mainProgram = "actual-server";
