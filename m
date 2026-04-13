From: "Mehmet Samet Duman" <yongdohyun@projecttick.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add yongdohyun
Date: Mon, 13 Apr 2026 16:29:48 +0000
Message-ID: <509620.patch.6cff2046d0cd@nixpkgs.nixlore.dev>
In-Reply-To: <509620@nixpkgs.nixlore.dev>
References: <509620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509620/commits/6cff2046d0cd8445a12ea7c9c73db2a4c1dce587
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 792be35e4563..267c3f38b98a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29999,6 +29999,13 @@
       { fingerprint = "D2A8 A906 ACA7 B6D6 575E 9A2F 3A49 5054 6EA6 9E5C"; }
     ];
   };
+  yongdohyun = {
+    name = "Mehmet Samet Duman";
+    email = "yongdohyun@projecttick.org";
+    github = "YongDo-Hyun";
+    githubId = 97219311;
+    keys = [ { fingerprint = "FB56 5272 D5AE 8B57 463D A965 E49B 53C9 18C3 39A6"; } ];
+  };
   yorickvp = {
     email = "yorickvanpelt@gmail.com";
     matrix = "@yorickvp:matrix.org";
