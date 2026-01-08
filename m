From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gwenhywfar: 5.12.1 -> 5.14.1
Date: Thu, 08 Jan 2026 14:54:00 +0000
Message-ID: <478093.patch.9152303bcea7@nixpkgs.nixlore.dev>
In-Reply-To: <478093@nixpkgs.nixlore.dev>
References: <478093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478093/commits/9152303bcea7ccc848d75d5c4f7ab606333f9985
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a1815354421757dbbeca0fb380280a7273d0d59)
---
 pkgs/development/libraries/aqbanking/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/aqbanking/sources.nix b/pkgs/development/libraries/aqbanking/sources.nix
index 05d37faa4994..52123d11584f 100644
--- a/pkgs/development/libraries/aqbanking/sources.nix
+++ b/pkgs/development/libraries/aqbanking/sources.nix
@@ -1,9 +1,9 @@
 {
   # https://www.aquamaniac.de/rdm/projects/gwenhywfar/files
   gwenhywfar = {
-    version = "5.12.1";
-    hash = "sha256-0YhEi5w6lwlyFCLuATS50Ld5CrdRQFjZngQ5njlGXdo=";
-    releaseId = "533";
+    version = "5.14.1";
+    hash = "sha256-iRb+qpnLlU+WPyy6jdLf/lfKz38oTa8A6rBxqtb+KrM=";
+    releaseId = "630";
   };
 
   # https://www.aquamaniac.de/rdm/projects/libchipcard/files
