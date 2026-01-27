From: "qzylinra" <225773816+qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flutter338: 3.38.8 -> 3.38.9
Date: Tue, 27 Jan 2026 22:18:29 +0000
Message-ID: <484548.patch.9dcd0b21b877@nixpkgs.nixlore.dev>
In-Reply-To: <484548@nixpkgs.nixlore.dev>
References: <484548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484548/commits/9dcd0b21b87786717a3adffe6feca5216ffa80c1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/versions/3_38/data.json | 84 +++++++++----------
 1 file changed, 42 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_38/data.json b/pkgs/development/compilers/flutter/versions/3_38/data.json
index 73ef9981c77a..51fece5e84b7 100644
--- a/pkgs/development/compilers/flutter/versions/3_38/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_38/data.json
@@ -1,73 +1,73 @@
 {
-  "version": "3.38.8",
-  "engineVersion": "db373eb85a06eb3d706af362a45d42d0972f4b46",
+  "version": "3.38.9",
+  "engineVersion": "587c18f873b8ab57330422bce09047420d9c7f42",
   "engineSwiftShaderHash": "sha256-ATVcuxqPHqHOWYyO7DoX9LdgUiO3INUi7m9Mc6ccc1M=",
   "engineSwiftShaderRev": "d040a5bab638bf7c226235c95787ba6288bb6416",
   "channel": "stable",
   "engineHashes": {
     "aarch64-linux": {
-      "aarch64-linux": "sha256-+W0t0hB374hb4wfseHJSlbe89TBDggOJ0J+jYAdpdHw=",
-      "x86_64-linux": "sha256-+W0t0hB374hb4wfseHJSlbe89TBDggOJ0J+jYAdpdHw="
+      "aarch64-linux": "sha256-qNd7MQstuebDt3QzNRMrBSog3/fvjxU6K5edb6afSiQ=",
+      "x86_64-linux": "sha256-qNd7MQstuebDt3QzNRMrBSog3/fvjxU6K5edb6afSiQ="
     },
     "x86_64-linux": {
-      "aarch64-linux": "sha256-YALndoVgrEGGLisYnDKQU9bU9XM16cdBji5IKKCK2xk=",
-      "x86_64-linux": "sha256-YALndoVgrEGGLisYnDKQU9bU9XM16cdBji5IKKCK2xk="
+      "aarch64-linux": "sha256-PKz/vbuOizcA+VvUBp+n7CI9+gGQ5V/pAwWuNI2y9mE=",
+      "x86_64-linux": "sha256-PKz/vbuOizcA+VvUBp+n7CI9+gGQ5V/pAwWuNI2y9mE="
     }
   },
-  "dartVersion": "3.10.7",
+  "dartVersion": "3.10.8",
   "dartHash": {
-    "x86_64-linux": "sha256-PZPskpxD0ZsEgKGOov9maZmHbTp+AtnHW46RjLEJ+qs=",
-    "aarch64-linux": "sha256-IRcX1PBPzOhNcdcp9Ppa5S7lpsvaQwElQb014rRXDkQ=",
-    "x86_64-darwin": "sha256-L5zxNiNlUmv0jlehqWbKiIU2ckpcUR9lzby36L15VHU=",
-    "aarch64-darwin": "sha256-HdZWlVSDaohuTUnzN+H8q2kPssj7omxt6sWch/kkL+o="
+    "x86_64-linux": "sha256-Rs3VfZ+ZtlGdqtTdiJ7Nx4+scNU2Hg444+3pIQ81hdk=",
+    "aarch64-linux": "sha256-bfxzGIdsRMm6v4CCweph1FKKh5vPmdC4CPZtkNegIkU=",
+    "x86_64-darwin": "sha256-HGL8S7BgQ7ktGjL/rsRsUUbolpFEe/Y9XAgmxsRYFjg=",
+    "aarch64-darwin": "sha256-XhTHNu6ctEp1+NydBjZREYARVtkptVo9TmdzoSV9z5I="
   },
-  "flutterHash": "sha256-SOVPHA6m2uZznom+WdzpLQse1ilGKEs83vLmBs42034=",
+  "flutterHash": "sha256-J1KCtyjrCfPAj/J6h0RPNvC72YnpkrDHKQ4aEi3lAko=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-N/grbYXaY6VaVi+NcdMIQUL98+1Koa58IcdVV3GskcA=",
-      "aarch64-linux": "sha256-riHPb+BmFnyJUCTXXxWo6TGRnbsKdzELTq5tUbK/0gk=",
-      "x86_64-darwin": "sha256-N/grbYXaY6VaVi+NcdMIQUL98+1Koa58IcdVV3GskcA=",
-      "x86_64-linux": "sha256-riHPb+BmFnyJUCTXXxWo6TGRnbsKdzELTq5tUbK/0gk="
+      "aarch64-darwin": "sha256-xBkWoKnBjcFlOmfSKe+xls0fW9ZMy0NMXvA9UKjafdQ=",
+      "aarch64-linux": "sha256-2ddBzZ1MUUDom5hTCPZMdyg3UKS3Ie45LDbu8vzdvD0=",
+      "x86_64-darwin": "sha256-xBkWoKnBjcFlOmfSKe+xls0fW9ZMy0NMXvA9UKjafdQ=",
+      "x86_64-linux": "sha256-2ddBzZ1MUUDom5hTCPZMdyg3UKS3Ie45LDbu8vzdvD0="
     },
     "fuchsia": {
-      "aarch64-darwin": "sha256-Za7buZDDh9hJG75Mj7o+OVVZhuarl2fY/I3AWpMRyuQ=",
-      "aarch64-linux": "sha256-Za7buZDDh9hJG75Mj7o+OVVZhuarl2fY/I3AWpMRyuQ=",
-      "x86_64-darwin": "sha256-Za7buZDDh9hJG75Mj7o+OVVZhuarl2fY/I3AWpMRyuQ=",
-      "x86_64-linux": "sha256-Za7buZDDh9hJG75Mj7o+OVVZhuarl2fY/I3AWpMRyuQ="
+      "aarch64-darwin": "sha256-wV1GrRSTkb1c/HroHdJ3DTX25X2TRa0NqUjJSF/cm8s=",
+      "aarch64-linux": "sha256-wV1GrRSTkb1c/HroHdJ3DTX25X2TRa0NqUjJSF/cm8s=",
+      "x86_64-darwin": "sha256-wV1GrRSTkb1c/HroHdJ3DTX25X2TRa0NqUjJSF/cm8s=",
+      "x86_64-linux": "sha256-wV1GrRSTkb1c/HroHdJ3DTX25X2TRa0NqUjJSF/cm8s="
     },
     "ios": {
-      "aarch64-darwin": "sha256-znwKZ+Qya/ELhbNvSyIgdybkN/wBgKUcWd2A2K7PwXk=",
-      "aarch64-linux": "sha256-znwKZ+Qya/ELhbNvSyIgdybkN/wBgKUcWd2A2K7PwXk=",
-      "x86_64-darwin": "sha256-znwKZ+Qya/ELhbNvSyIgdybkN/wBgKUcWd2A2K7PwXk=",
-      "x86_64-linux": "sha256-znwKZ+Qya/ELhbNvSyIgdybkN/wBgKUcWd2A2K7PwXk="
+      "aarch64-darwin": "sha256-WSmhUyRNJVsLhr/CVJxY3YOYIq5ljcHZUSsPFR0NNeY=",
+      "aarch64-linux": "sha256-WSmhUyRNJVsLhr/CVJxY3YOYIq5ljcHZUSsPFR0NNeY=",
+      "x86_64-darwin": "sha256-WSmhUyRNJVsLhr/CVJxY3YOYIq5ljcHZUSsPFR0NNeY=",
+      "x86_64-linux": "sha256-WSmhUyRNJVsLhr/CVJxY3YOYIq5ljcHZUSsPFR0NNeY="
     },
     "linux": {
-      "aarch64-darwin": "sha256-OdVeSFVrv4tyUWHqfRhSNE7YC1Z7aru1nN+qdD34xsQ=",
-      "aarch64-linux": "sha256-OdVeSFVrv4tyUWHqfRhSNE7YC1Z7aru1nN+qdD34xsQ=",
-      "x86_64-darwin": "sha256-YNAinnjmKqwFGAQR9cxvDQF+mzePqSxS20eQGDepXi8=",
-      "x86_64-linux": "sha256-YNAinnjmKqwFGAQR9cxvDQF+mzePqSxS20eQGDepXi8="
+      "aarch64-darwin": "sha256-b7hW5Civj6O/d8ttDI45ZeR3tDuwp8UoLwfA4ki/OP8=",
+      "aarch64-linux": "sha256-b7hW5Civj6O/d8ttDI45ZeR3tDuwp8UoLwfA4ki/OP8=",
+      "x86_64-darwin": "sha256-arjSrUA3wGHg7hFX5bqVOduEthhUm3Nb6VxiW+Otco4=",
+      "x86_64-linux": "sha256-arjSrUA3wGHg7hFX5bqVOduEthhUm3Nb6VxiW+Otco4="
     },
     "macos": {
-      "aarch64-darwin": "sha256-brOAy7+RMV1ETP+VYudO28uLUzZjVUYz2UtKTh4Z1tM=",
-      "aarch64-linux": "sha256-brOAy7+RMV1ETP+VYudO28uLUzZjVUYz2UtKTh4Z1tM=",
-      "x86_64-darwin": "sha256-brOAy7+RMV1ETP+VYudO28uLUzZjVUYz2UtKTh4Z1tM=",
-      "x86_64-linux": "sha256-brOAy7+RMV1ETP+VYudO28uLUzZjVUYz2UtKTh4Z1tM="
+      "aarch64-darwin": "sha256-ANWA2g802hNskwO62gvOt2FavV5d2+0zUE8Vkir7gfY=",
+      "aarch64-linux": "sha256-ANWA2g802hNskwO62gvOt2FavV5d2+0zUE8Vkir7gfY=",
+      "x86_64-darwin": "sha256-ANWA2g802hNskwO62gvOt2FavV5d2+0zUE8Vkir7gfY=",
+      "x86_64-linux": "sha256-ANWA2g802hNskwO62gvOt2FavV5d2+0zUE8Vkir7gfY="
     },
     "universal": {
-      "aarch64-darwin": "sha256-WvtXBpGiYFwftDUGPv1K1MTwgMgr9pYiNL0OVb5d6aU=",
-      "aarch64-linux": "sha256-Eind2loMk2FhiSStQz5ba3VTW/OE4CLTdi+iQjqt2Es=",
-      "x86_64-darwin": "sha256-xKogeQIrGaj7Cqm0F588sE9tGsW/2h1J8zRntLy59C4=",
-      "x86_64-linux": "sha256-smkYuoZJGkG2m2P3LcMv6+CwxQcMvWIa2EBUIDrF7wo="
+      "aarch64-darwin": "sha256-RCxd3GLmfllijsmgo5KZN5dHsQGJ6rUyLe4pbKgwM2o=",
+      "aarch64-linux": "sha256-6Ucv4NzG3t3KbVq/oAkDakLnxp5wUt5K5Ob098RIpJ0=",
+      "x86_64-darwin": "sha256-a3yJAHT/fkPQ2IW+ukgbzO8/SSMKDN3gHa4igjYJk/Y=",
+      "x86_64-linux": "sha256-IkzIxvOQmTrVoMAnoGV3x5keu1yFi7DJqTrUGw9MhHc="
     },
     "web": {
-      "aarch64-darwin": "sha256-au5EMX9zvkCfw5mbJBvmK/bYyc09uL7JNGgeTWSEJ/o=",
-      "aarch64-linux": "sha256-au5EMX9zvkCfw5mbJBvmK/bYyc09uL7JNGgeTWSEJ/o=",
-      "x86_64-darwin": "sha256-au5EMX9zvkCfw5mbJBvmK/bYyc09uL7JNGgeTWSEJ/o=",
-      "x86_64-linux": "sha256-au5EMX9zvkCfw5mbJBvmK/bYyc09uL7JNGgeTWSEJ/o="
+      "aarch64-darwin": "sha256-pjVDBHNXLZZzETh3f+Xj0bH83kZ8U23l50mO7owtETA=",
+      "aarch64-linux": "sha256-pjVDBHNXLZZzETh3f+Xj0bH83kZ8U23l50mO7owtETA=",
+      "x86_64-darwin": "sha256-pjVDBHNXLZZzETh3f+Xj0bH83kZ8U23l50mO7owtETA=",
+      "x86_64-linux": "sha256-pjVDBHNXLZZzETh3f+Xj0bH83kZ8U23l50mO7owtETA="
     },
     "windows": {
-      "x86_64-darwin": "sha256-36ixL59Vqph2QkbnesJDOPX9v5m/Epx6AAqvVKiM7sg=",
-      "x86_64-linux": "sha256-36ixL59Vqph2QkbnesJDOPX9v5m/Epx6AAqvVKiM7sg="
+      "x86_64-darwin": "sha256-K4YqHcsxHwdTWdC6dX8wF7vlA6Q1Xj+NAkOjO6G7O1Q=",
+      "x86_64-linux": "sha256-K4YqHcsxHwdTWdC6dX8wF7vlA6Q1Xj+NAkOjO6G7O1Q="
     }
   },
   "pubspecLock": {
