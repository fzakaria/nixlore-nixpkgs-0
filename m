From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] maintainers: add b12f
Date: Wed, 18 Feb 2026 08:36:25 +0000
Message-ID: <491672.patch.54021e735526@nixpkgs.nixlore.dev>
In-Reply-To: <491672@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672/commits/54021e735526820d2050e146810a350a7a55b4cd
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b80c106e184c..34f3983b3402 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3094,6 +3094,13 @@
     githubId = 2998834;
     name = "Bruno Rodrigues";
   };
+  b12f = {
+    email = "hello@benjaminbaedorf.eu";
+    github = "b12f";
+    githubId = 11312895;
+    name = "Benjamin Yule Bädorf";
+    keys = [ { fingerprint = "FC62 3BBC BD26 04D5 CC9D 90BA E77B 0AAA F0D9 B76B"; } ];
+  };
   b4dm4n = {
     email = "fabianm88@gmail.com";
     github = "B4dM4n";
