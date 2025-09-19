From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_update:_jing-trang_20181222_=E2=86=92_20241231?=
Date: Fri, 19 Sep 2025 03:01:27 +0000
Message-ID: <444201.patch.2569a04b8049@nixpkgs.nixlore.dev>
In-Reply-To: <444201@nixpkgs.nixlore.dev>
References: <444201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444201/commits/2569a04b80491e90d51b13b23311d6c619d34a01
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/xml/jing-trang/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/xml/jing-trang/default.nix b/pkgs/tools/text/xml/jing-trang/default.nix
index 4dafa9980a31..ff1a92c62e75 100644
--- a/pkgs/tools/text/xml/jing-trang/default.nix
+++ b/pkgs/tools/text/xml/jing-trang/default.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation rec {
   pname = "jing-trang";
-  version = "20181222";
+  version = "20241231";
 
   src = fetchFromGitHub {
     owner = "relaxng";
