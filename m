From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeyple: unstable-2021-04-10 -> 1.2.2
Date: Tue, 09 Sep 2025 03:46:50 +0000
Message-ID: <441375.patch.1c740a6f3c5f@nixpkgs.nixlore.dev>
In-Reply-To: <441375@nixpkgs.nixlore.dev>
References: <441375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441375/commits/1c740a6f3c5f577e6ea928c896c5cc13c588f29a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeyple/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zeyple/package.nix b/pkgs/by-name/ze/zeyple/package.nix
index 7bf788f6ea8d..c3d7e8dca7c7 100644
--- a/pkgs/by-name/ze/zeyple/package.nix
+++ b/pkgs/by-name/ze/zeyple/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "zeyple";
-  version = "unstable-2021-04-10";
+  version = "1.2.2";
 
   format = "other";
 
