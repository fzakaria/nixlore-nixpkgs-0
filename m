From: "Cosipa" <cosipa@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add Cosipa
Date: Mon, 09 Nov 2026 22:38:30 +0000
Message-ID: <585745.patch.0ba77fc54705@nixpkgs.nixlore.dev>
In-Reply-To: <585745@nixpkgs.nixlore.dev>
References: <585745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585745/commits/0ba77fc54705c423631fe9795af502bf18cb68f5
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c7d9e7a41a1c..945e37506a24 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5981,6 +5981,15 @@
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
