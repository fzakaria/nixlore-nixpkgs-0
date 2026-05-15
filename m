From: "Jaiden Riordan" <me@jaiden.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] maintainers: add nothingneko
Date: Fri, 15 May 2026 19:28:02 +0000
Message-ID: <520605.patch.ffc64e396086@nixpkgs.nixlore.dev>
In-Reply-To: <520605@nixpkgs.nixlore.dev>
References: <520605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520605/commits/ffc64e39608611d234fac0e03fca49bdab344772
X-GitHub-Login: nothingneko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b88bf12a1a69..afcbd25c639e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18664,7 +18664,7 @@
     github = "msgilligan";
     githubId = 61612;
     name = "Sean Gilligan";
-    keys = [ { fingerprint = "3B66 ACFA D10F 02AA B1D5  2CB1 8DD0 D81D 7D1F C61A"; } ];
+    keys = [ { fingerprint = "3B66 ACFA D10F 02AA B1D5  2CB1 8DD0 D81D 7D1F C61A"; } ];
   };
   mshnwq = {
     email = "mshnwq.com@gmail.com";
@@ -20035,6 +20035,15 @@
     githubId = 1254858;
     keys = [ { fingerprint = "BE62 7373 8E61 6D6D 1B3A  08E8 A21A 0202 4881 6103"; } ];
   };
+  nothingneko = {
+      name = "Jaiden Riordan";
+      email = "me@jaiden.sh";
+      github = "nothingneko";
+      githubId = 37665485;
+      keys = [{
+        fingerprint = "3C61 D1EA 324D 5BF0 23CC  1A6E 641F 4714 D5B2 4331";
+      }];
+    };
   notohh = {
     email = "contact@notohh.dev";
     github = "notohh";
