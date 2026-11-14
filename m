From: "Cosipa" <cosipa@posteo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add Cosipa
Date: Sat, 14 Nov 2026 11:27:57 +0000
Message-ID: <588090.patch.b0f418e33d4d@nixpkgs.nixlore.dev>
In-Reply-To: <588090@nixpkgs.nixlore.dev>
References: <588090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588090/commits/b0f418e33d4dd89b1481997155646d71f8026388
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 49aa07ac9d26..ddfa93eb7338 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6024,6 +6024,15 @@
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
