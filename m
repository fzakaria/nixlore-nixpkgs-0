From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add abkein
Date: Tue, 10 Nov 2026 19:44:14 +0000
Message-ID: <586342.patch.bea04b82112e@nixpkgs.nixlore.dev>
In-Reply-To: <586342@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342/commits/bea04b82112e55f0df7873a1bd8dc9ab96c4ac24
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4bf41c694010..4d8b2175963b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -565,6 +565,18 @@
     githubId = 908758;
     name = "Abigail Bunyan";
   };
+  abkein = {
+    email = "rickbatra0z@gmail.com";
+    githubId = 55838194;
+    github = "abkein";
+    matrix = "@ab-kein:matrix.org";
+    name = "Ab Kein";
+    keys = [
+      {
+        fingerprint = "1702 7FA2 CDE2 89D5 D161  3C39 94A8 4F22 E630 CA42";
+      }
+    ];
+  };
   aboseley = {
     email = "adam.boseley@gmail.com";
     github = "aboseley";
