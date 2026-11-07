From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mango: add ryand56 to maintainers
Date: Sat, 07 Nov 2026 12:50:13 +0000
Message-ID: <584468.patch.c34d5e5091c5@nixpkgs.nixlore.dev>
In-Reply-To: <584468@nixpkgs.nixlore.dev>
References: <584468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584468/commits/c34d5e5091c5ca4cb0e906d1ab61917219e426d2
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index e34974cf26f1..6974c51992f4 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -82,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
       hustlerone
       samiser
       yvnth
+      ryand56
     ];
     platforms = lib.platforms.linux;
   };
