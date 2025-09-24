From: "kqr" <a@xkqr.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add kqr
Date: Wed, 24 Sep 2025 14:16:21 +0000
Message-ID: <445805.patch.dc317ab8c56f@nixpkgs.nixlore.dev>
In-Reply-To: <445805@nixpkgs.nixlore.dev>
References: <445805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445805/commits/dc317ab8c56fb9fc4b8b2d06f3576d95b4cdef77
X-GitHub-Login: kqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 05c8f2ccd16b..57f60f750b87 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13759,6 +13759,12 @@
     githubId = 7763184;
     name = "kpcyrd";
   };
+  kqr = {
+    name = "Christoffer Stjernlöf";
+    github = "kqr";
+    githubId = 356598;
+    email = "nixpkgs@xkqr.org";
+  };
   kquick = {
     email = "quick@sparq.org";
     github = "kquick";
