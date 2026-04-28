From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/42] auto-multiple-choice: update changelog
Date: Tue, 28 Apr 2026 22:00:52 +0000
Message-ID: <514568.patch.cb3ef9e8b52b@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/cb3ef9e8b52b2f0ad70107b04d6369bae1bf4e15
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-multiple-choice/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
index 9c754efdfb61..5df82d8286e2 100644
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -175,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
       For usage instructions, see documentation at the project's homepage.
     '';
     homepage = "https://www.auto-multiple-choice.net/";
-    changelog = "https://gitlab.com/jojo_boulix/auto-multiple-choice/-/blob/master/ChangeLog";
+    changelog = "https://gitlab.com/a10684/auto-multiple-choice/-/blob/master/ChangeLog";
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.thblt ];
     platforms = lib.platforms.all;
