From: "Cosipa" <cosipa@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add Cosipa
Date: Mon, 09 Nov 2026 16:51:15 +0000
Message-ID: <585573.patch.1e8ebfac7a88@nixpkgs.nixlore.dev>
In-Reply-To: <585573@nixpkgs.nixlore.dev>
References: <585573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585573/commits/1e8ebfac7a88c67901a35723776352c621c1b91b
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bcb27b7fe65c..1f6d3c7fc47f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5975,6 +5975,15 @@
     githubId = 44802527;
     name = "corps-fini";
   };
+  Cosipa = {
+    email = "cosipa@posteo.me";
+    github = "Cosipa";
+    githubId = 219423800;
+    name = "Cosipa";
+    keys = [
+      { fingerprint = "2C92 F4C9 475D E7B8 A843  80E9 A852 3AE1 22FE 6E85"; }
+    ];
+  };
   costrouc = {
     email = "chris.ostrouchov@gmail.com";
     github = "costrouc";
