From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grin: 1.3.0-unstable-2023-08-30 -> 1.3.0
Date: Fri, 22 Aug 2025 23:55:56 +0000
Message-ID: <436019.patch.ae9d41a49c74@nixpkgs.nixlore.dev>
In-Reply-To: <436019@nixpkgs.nixlore.dev>
References: <436019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436019/commits/ae9d41a49c74ebc137b5713fca8ee90fa7135011
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grin/package.nix b/pkgs/by-name/gr/grin/package.nix
index 4a8e0d7a916f..1ff2d04406dd 100644
--- a/pkgs/by-name/gr/grin/package.nix
+++ b/pkgs/by-name/gr/grin/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "grin";
-  version = "1.3.0-unstable-2023-08-30";
+  version = "1.3.0";
   namePrefix = "";
   pyproject = true;
 
