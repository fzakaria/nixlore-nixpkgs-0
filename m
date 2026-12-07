From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/doc/manual: added redirect links
Date: Mon, 07 Dec 2026 12:51:09 +0000
Message-ID: <598753.patch.2b2c9623e13e@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/2b2c9623e13e52cfdc85a6b5669e82b738fe712c
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 0d3767a0d5c3..73bc52e6897e 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -3109,5 +3109,11 @@
   ],
   "module-services-falco-best-practices": [
     "index.html#module-services-falco-best-practices"
+  ],
+  "module-boot-tmpfiles-backends": [
+    "index.html#module-boot-tmpfiles-backends"
+  ],
+  "module-boot-tmpfiles-backends-examples": [
+    "index.html#module-boot-tmpfiles-backends-examples"
   ]
 }
