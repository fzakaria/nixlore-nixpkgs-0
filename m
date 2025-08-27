From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add Notarin
Date: Wed, 27 Aug 2025 06:53:47 +0000
Message-ID: <437419.patch.23b46d910185@nixpkgs.nixlore.dev>
In-Reply-To: <437419@nixpkgs.nixlore.dev>
References: <437419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437419/commits/23b46d910185f39f95a86a193ac4babdae251758
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d072e72875e8..cc267594de8f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18588,6 +18588,14 @@
     githubId = 30374463;
     name = "Michal S.";
   };
+  Notarin = {
+    name = "Notarin Steele";
+    email = "424c414e4b@gmail.com";
+    github = "Notarin";
+    githubId = 25104390;
+    keys = [ { fingerprint = "4E15 9433 48D9 7BA7 E8B8  B0FF C38F D346 AE36 36FB"; } ];
+    matrix = "@notarin:matrix.org";
+  };
   NotAShelf = {
     name = "NotAShelf";
     email = "raf@notashelf.dev";
