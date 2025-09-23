From: "William Bezuidenhout" <william.bezuidenhout@sourcegraph.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add burmudar
Date: Tue, 23 Sep 2025 10:31:48 +0000
Message-ID: <445498.patch.546906f142cd@nixpkgs.nixlore.dev>
In-Reply-To: <445498@nixpkgs.nixlore.dev>
References: <445498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445498/commits/546906f142cd0249872c8fa5b2ad4b5e55705f01
X-GitHub-Login: burmudar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 09ca05897dba..27be7614e63a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3929,6 +3929,12 @@
     name = "Builditluc";
     keys = [ { fingerprint = "FF16E475723B8C1E57A6B2569374074AE2D6F20E"; } ];
   };
+  burmudar = {
+    email = "william.bezuidenhout@gmail.com";
+    github = "burmudar";
+    githubId = 1001709;
+    name = "William Bezuidenhout";
+  };
   buurro = {
     email = "marcoburro98@gmail.com";
     github = "buurro";
