From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: 26.1->26.2
Date: Tue, 14 Jul 2026 05:05:56 +0000
Message-ID: <541693.patch.052531c028b7@nixpkgs.nixlore.dev>
In-Reply-To: <541693@nixpkgs.nixlore.dev>
References: <541693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541693/commits/052531c028b7a6806820c5781924eccf47c61f77
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minecraft-server/versions.json | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mi/minecraft-server/versions.json b/pkgs/by-name/mi/minecraft-server/versions.json
index ac403058dc95..64963243b8d1 100644
--- a/pkgs/by-name/mi/minecraft-server/versions.json
+++ b/pkgs/by-name/mi/minecraft-server/versions.json
@@ -1,4 +1,10 @@
 {
+  "26.2": {
+	  "sha1": "823e2250d24b3ddac457a60c92a6a941943fcd6a",
+	  "url": "https://piston-data.mojang.com/v1/objects/823e2250d24b3ddac457a60c92a6a941943fcd6a/server.jar",
+	  "version": "26.2",
+	  "javaVersion": 25
+  },
   "26.1": {
     "sha1": "97ccd4c0ed3f81bbb7bfacddd1090b0c56f9bc51",
     "url": "https://piston-data.mojang.com/v1/objects/97ccd4c0ed3f81bbb7bfacddd1090b0c56f9bc51/server.jar",
