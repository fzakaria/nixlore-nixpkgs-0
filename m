From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osquery: 5.21.0 -> 5.22.1
Date: Sat, 28 Mar 2026 09:15:19 +0000
Message-ID: <504324.patch.cbea3a96cf26@nixpkgs.nixlore.dev>
In-Reply-To: <504324@nixpkgs.nixlore.dev>
References: <504324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504324/commits/cbea3a96cf263b5e011153342b69087364e93a2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osquery/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/os/osquery/info.json b/pkgs/by-name/os/osquery/info.json
index e1000323a44f..0c58702304b0 100644
--- a/pkgs/by-name/os/osquery/info.json
+++ b/pkgs/by-name/os/osquery/info.json
@@ -1,13 +1,13 @@
 {
     "openssl": {
-        "hash": "sha256-ACotazC1i/S+pGxDvdljZar42qbEKHgqpP7uBtoZffM=",
-        "url": "https://www.openssl.org/source/openssl-3.4.1.tar.gz"
+        "hash": "sha256-sb/tzVson/Iq7ofJ1gD1FXZ+v0X3cWjLbWTyMfUYqC4=",
+        "url": "https://www.openssl.org/source/openssl-3.6.1.tar.gz"
     },
     "osquery": {
         "fetchSubmodules": true,
-        "hash": "sha256-HXu/D/EZ5pJkzdXikmQGM1Gx+dFXJ7kRAZ5FauSL9z0=",
+        "hash": "sha256-T1diraffNXozuOtwAXweZhfybcIJTFvvTy0s/HFU6M0=",
         "owner": "osquery",
         "repo": "osquery",
-        "rev": "5.21.0"
+        "rev": "5.22.1"
     }
 }
