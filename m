From: "qzylinra" <225773816+qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flutter341: 3.41.0-0.0.pre -> 3.41.0-0.1.pre
Date: Sat, 17 Jan 2026 00:48:28 +0000
Message-ID: <480864.patch.c43c23ff20b4@nixpkgs.nixlore.dev>
In-Reply-To: <480864@nixpkgs.nixlore.dev>
References: <480864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480864/commits/c43c23ff20b4ae1669defa2f22e7b2af4d9a9c46
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/versions/3_41/data.json | 84 +++++++++----------
 1 file changed, 42 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_41/data.json b/pkgs/development/compilers/flutter/versions/3_41/data.json
index 4de9f505b518..7ae21147540c 100644
--- a/pkgs/development/compilers/flutter/versions/3_41/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_41/data.json
@@ -1,73 +1,73 @@
 {
-  "version": "3.41.0-0.0.pre",
-  "engineVersion": "b267090e310ab697b55c84373da954674f653b37",
+  "version": "3.41.0-0.1.pre",
+  "engineVersion": "d8756bc5ef1a76d727745d21fd1cf195340c1020",
   "engineSwiftShaderHash": "sha256-qbtCl2nTpmtp9dnaoXc7rF3RqLnAZEmzw1BzPoCRWrc=",
   "engineSwiftShaderRev": "794b0cfce1d828d187637e6d932bae484fbe0976",
   "channel": "beta",
   "engineHashes": {
     "aarch64-linux": {
-      "aarch64-linux": "sha256-gj88N0quFjRnL4lHx4I4OxJtEysFgjBCe/afTmWcrZE=",
-      "x86_64-linux": "sha256-gj88N0quFjRnL4lHx4I4OxJtEysFgjBCe/afTmWcrZE="
+      "aarch64-linux": "sha256-yYYGQB2KKjbZxeAiq22sNUcendh3MKy6fGWU9BGyQ+U=",
+      "x86_64-linux": "sha256-yYYGQB2KKjbZxeAiq22sNUcendh3MKy6fGWU9BGyQ+U="
     },
     "x86_64-linux": {
-      "aarch64-linux": "sha256-X5WemobYTR7DUWJBkAA+jYcZQGy6Emsjcd8GP9gzvxI=",
-      "x86_64-linux": "sha256-X5WemobYTR7DUWJBkAA+jYcZQGy6Emsjcd8GP9gzvxI="
+      "aarch64-linux": "sha256-q/KfydE5uUMXAu2tF2xTrkBlTnbnrNN6XZbd0ExOdtk=",
+      "x86_64-linux": "sha256-q/KfydE5uUMXAu2tF2xTrkBlTnbnrNN6XZbd0ExOdtk="
     }
   },
-  "dartVersion": "3.11.0-296.3.beta",
+  "dartVersion": "3.11.0-296.4.beta",
   "dartHash": {
-    "x86_64-linux": "sha256-zNir1Y8JvSN8RBVeIXlgDe0GRzsg/41/nZc1qmntYxo=",
-    "aarch64-linux": "sha256-5nbQBvCS1eF/j045LaG2YDj3aF8nWQNrgP4kasBEXhg=",
-    "x86_64-darwin": "sha256-0Gbvx3VD+rxwxHMxgybv/X/bmWf2pMxjlAAU3p9aNt0=",
-    "aarch64-darwin": "sha256-AlFoLzT5shj89YNQF5f4upDb9OHkGO6jTJoZ+e10z7E="
+    "x86_64-linux": "sha256-7K4IreZXaF9l8XL544miwKs5GjhxWQE51otR6cD0Qkk=",
+    "aarch64-linux": "sha256-5aQGrc1GD8hfut0qnGH+u4TcrHzCm0fM9rvu0dFGSQk=",
+    "x86_64-darwin": "sha256-/hifcVYo3B18i/77KCtYfHb1kj4ZdcIIaKBpo04BW/Q=",
+    "aarch64-darwin": "sha256-HRucig/9pSM9Z2EbRRjyL3/3BNz+63J76dMwBnjVuPY="
   },
-  "flutterHash": "sha256-AxuVzZPUKTjijWTLs4WN1+RnBX1CAndbDRu0CUy9gLM=",
+  "flutterHash": "sha256-7y48/WTa3updXsMCXUUuEwucLPYD8SErAyr0CAvrNKU=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-vagA/Az21e5UZlQlGnJOsXQFPcW6qZGa/sG3SmdpLeU=",
-      "aarch64-linux": "sha256-59jo/Zz0AwdRcpy/14NAkNtX/6ZB8I37CYMbHO59LN0=",
-      "x86_64-darwin": "sha256-vagA/Az21e5UZlQlGnJOsXQFPcW6qZGa/sG3SmdpLeU=",
-      "x86_64-linux": "sha256-59jo/Zz0AwdRcpy/14NAkNtX/6ZB8I37CYMbHO59LN0="
+      "aarch64-darwin": "sha256-CjNjxLgC89UkhAAkMtId5aMt41KxORT/IIn3U3NUF3g=",
+      "aarch64-linux": "sha256-KyDzSlQoZvnJA5UHstizry6nt7fr9xvEuHHnLlYO47I=",
+      "x86_64-darwin": "sha256-CjNjxLgC89UkhAAkMtId5aMt41KxORT/IIn3U3NUF3g=",
+      "x86_64-linux": "sha256-KyDzSlQoZvnJA5UHstizry6nt7fr9xvEuHHnLlYO47I="
     },
     "fuchsia": {
-      "aarch64-darwin": "sha256-5pulAyTTFU604m5nC/TBis5kMrzM35M1N6aQYWnW5Rk=",
-      "aarch64-linux": "sha256-5pulAyTTFU604m5nC/TBis5kMrzM35M1N6aQYWnW5Rk=",
-      "x86_64-darwin": "sha256-5pulAyTTFU604m5nC/TBis5kMrzM35M1N6aQYWnW5Rk=",
-      "x86_64-linux": "sha256-5pulAyTTFU604m5nC/TBis5kMrzM35M1N6aQYWnW5Rk="
+      "aarch64-darwin": "sha256-La0NcuyWFmm+9hbqSueEH64Y5eS8qQIOMPFm4Fhpabw=",
+      "aarch64-linux": "sha256-La0NcuyWFmm+9hbqSueEH64Y5eS8qQIOMPFm4Fhpabw=",
+      "x86_64-darwin": "sha256-La0NcuyWFmm+9hbqSueEH64Y5eS8qQIOMPFm4Fhpabw=",
+      "x86_64-linux": "sha256-La0NcuyWFmm+9hbqSueEH64Y5eS8qQIOMPFm4Fhpabw="
     },
     "ios": {
-      "aarch64-darwin": "sha256-69MG+u0v+arjPlkApyXNLsRjOuQmAZJJxR8VgPX152c=",
-      "aarch64-linux": "sha256-69MG+u0v+arjPlkApyXNLsRjOuQmAZJJxR8VgPX152c=",
-      "x86_64-darwin": "sha256-69MG+u0v+arjPlkApyXNLsRjOuQmAZJJxR8VgPX152c=",
-      "x86_64-linux": "sha256-69MG+u0v+arjPlkApyXNLsRjOuQmAZJJxR8VgPX152c="
+      "aarch64-darwin": "sha256-e1ZS2zS++jsYC9KgPSvLO4flwc60PGAPA7Kn1fFnSa8=",
+      "aarch64-linux": "sha256-e1ZS2zS++jsYC9KgPSvLO4flwc60PGAPA7Kn1fFnSa8=",
+      "x86_64-darwin": "sha256-e1ZS2zS++jsYC9KgPSvLO4flwc60PGAPA7Kn1fFnSa8=",
+      "x86_64-linux": "sha256-e1ZS2zS++jsYC9KgPSvLO4flwc60PGAPA7Kn1fFnSa8="
     },
     "linux": {
-      "aarch64-darwin": "sha256-2UKl+82OiEKMe2W5hq0FHiP4HsYV1Xc7PrOqOdD+794=",
-      "aarch64-linux": "sha256-2UKl+82OiEKMe2W5hq0FHiP4HsYV1Xc7PrOqOdD+794=",
-      "x86_64-darwin": "sha256-10YBzBQuz4HZXrgUANc289Ik7embKGt/a59vlxFVsUo=",
-      "x86_64-linux": "sha256-10YBzBQuz4HZXrgUANc289Ik7embKGt/a59vlxFVsUo="
+      "aarch64-darwin": "sha256-LSkd7OoN0znxoqklUFAkP2U9N10CPs+0YOcCS/WgUPs=",
+      "aarch64-linux": "sha256-LSkd7OoN0znxoqklUFAkP2U9N10CPs+0YOcCS/WgUPs=",
+      "x86_64-darwin": "sha256-5Zy1Oksof7z00f1j2IMiQFIqrvAMx/L7pFbUb7vh3AE=",
+      "x86_64-linux": "sha256-5Zy1Oksof7z00f1j2IMiQFIqrvAMx/L7pFbUb7vh3AE="
     },
     "macos": {
-      "aarch64-darwin": "sha256-t8vbVZqBxgR8nj27oFOMYEWvCtceFijqMQ4NjwRpUa4=",
-      "aarch64-linux": "sha256-t8vbVZqBxgR8nj27oFOMYEWvCtceFijqMQ4NjwRpUa4=",
-      "x86_64-darwin": "sha256-t8vbVZqBxgR8nj27oFOMYEWvCtceFijqMQ4NjwRpUa4=",
-      "x86_64-linux": "sha256-t8vbVZqBxgR8nj27oFOMYEWvCtceFijqMQ4NjwRpUa4="
+      "aarch64-darwin": "sha256-7ZvSoZX/I4DarIHMIJMcWZFvvj499iPu6nIL7iqQq60=",
+      "aarch64-linux": "sha256-7ZvSoZX/I4DarIHMIJMcWZFvvj499iPu6nIL7iqQq60=",
+      "x86_64-darwin": "sha256-7ZvSoZX/I4DarIHMIJMcWZFvvj499iPu6nIL7iqQq60=",
+      "x86_64-linux": "sha256-7ZvSoZX/I4DarIHMIJMcWZFvvj499iPu6nIL7iqQq60="
     },
     "universal": {
-      "aarch64-darwin": "sha256-CRl4/vH2TWdbSp0QeuNd68QJHdS6WAnB3YBk/Zy7tPE=",
-      "aarch64-linux": "sha256-HAM7et8BxNd96W3JmZ8wQ61K9lvLKLcbfuukQBS+ZFQ=",
-      "x86_64-darwin": "sha256-d68qgmEAPpPGnUp/2xOon8AnzG8AHWAVOAH/mzqKSZE=",
-      "x86_64-linux": "sha256-zUmnHACzbatTrl1c+fDU2BTT198KGdI5mgH/gX7Rq+E="
+      "aarch64-darwin": "sha256-0konzDQ0QMyBuycsY5hvynWaPpZymHcPxamRGS67fDc=",
+      "aarch64-linux": "sha256-kbEu2lIoxKNv5l1HSdCyUOc/azqFrRrAIVdeJ8PImJY=",
+      "x86_64-darwin": "sha256-A21agBBzBU08eQcR2yHGxN7rKlbh8uxXZDPHTLwK1CE=",
+      "x86_64-linux": "sha256-2gXvsNQFsTUbGVhqm6ngBa+dCv+ZN42zCHpIoheBFLg="
     },
     "web": {
-      "aarch64-darwin": "sha256-bb64PCxrdMONx4bHZlBD0oXrJKay+/uqhwzNuPkv7OA=",
-      "aarch64-linux": "sha256-bb64PCxrdMONx4bHZlBD0oXrJKay+/uqhwzNuPkv7OA=",
-      "x86_64-darwin": "sha256-bb64PCxrdMONx4bHZlBD0oXrJKay+/uqhwzNuPkv7OA=",
-      "x86_64-linux": "sha256-bb64PCxrdMONx4bHZlBD0oXrJKay+/uqhwzNuPkv7OA="
+      "aarch64-darwin": "sha256-kRfdhiSstiC6IFgYIhOCz5SgJdqcx9mPcq0AFqNUr1A=",
+      "aarch64-linux": "sha256-kRfdhiSstiC6IFgYIhOCz5SgJdqcx9mPcq0AFqNUr1A=",
+      "x86_64-darwin": "sha256-kRfdhiSstiC6IFgYIhOCz5SgJdqcx9mPcq0AFqNUr1A=",
+      "x86_64-linux": "sha256-kRfdhiSstiC6IFgYIhOCz5SgJdqcx9mPcq0AFqNUr1A="
     },
     "windows": {
-      "x86_64-darwin": "sha256-NPEIZSa1qzjSyWmp338CHI0euq+XFDWjNak6zS0wtL4=",
-      "x86_64-linux": "sha256-NPEIZSa1qzjSyWmp338CHI0euq+XFDWjNak6zS0wtL4="
+      "x86_64-darwin": "sha256-tGpjWn6XrOQkGDKn0eu39gBQREaYsiK3ygE/SAF0Jag=",
+      "x86_64-linux": "sha256-tGpjWn6XrOQkGDKn0eu39gBQREaYsiK3ygE/SAF0Jag="
     }
   },
   "pubspecLock": {
