From: "chuu-p" <chuu801@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] slippi-launcher: fix maintainer chuu->chuu-p
Date: Sat, 07 Feb 2026 22:26:06 +0000
Message-ID: <488107.patch.d17e95deb116@nixpkgs.nixlore.dev>
In-Reply-To: <488107@nixpkgs.nixlore.dev>
References: <488107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488107/commits/d17e95deb11607a5595c39af49bae9f2d2df2822
X-GitHub-Login: chuu-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slippi-launcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sl/slippi-launcher/package.nix b/pkgs/by-name/sl/slippi-launcher/package.nix
index ccd878f1d5dc..366f09b835b6 100644
--- a/pkgs/by-name/sl/slippi-launcher/package.nix
+++ b/pkgs/by-name/sl/slippi-launcher/package.nix
@@ -30,7 +30,7 @@
       "x86_64-linux"
     ];
     maintainers = with lib.maintainers; [
-      chuu
+      chuu-p
     ];
   };
 in
