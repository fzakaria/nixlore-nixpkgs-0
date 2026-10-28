From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osquery: 5.23.1 -> 5.24.0
Date: Wed, 28 Oct 2026 12:57:16 +0000
Message-ID: <580042.patch.c3e64918c4a2@nixpkgs.nixlore.dev>
In-Reply-To: <580042@nixpkgs.nixlore.dev>
References: <580042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580042/commits/c3e64918c4a207dbcf18deea1db0dfa66ce58a86
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b75e0eb3b44e63ac7c6b4e25561ab8b62691419)
---
 pkgs/by-name/os/osquery/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/os/osquery/info.json b/pkgs/by-name/os/osquery/info.json
index 6c92193a4299..8be309a5f437 100644
--- a/pkgs/by-name/os/osquery/info.json
+++ b/pkgs/by-name/os/osquery/info.json
@@ -1,13 +1,13 @@
 {
     "openssl": {
-        "hash": "sha256-sb/tzVson/Iq7ofJ1gD1FXZ+v0X3cWjLbWTyMfUYqC4=",
-        "url": "https://www.openssl.org/source/openssl-3.6.1.tar.gz"
+        "hash": "sha256-ohV8KDDv3sN4iTmwDJsGODBtPwu7dtxIMu5QO7OX35g=",
+        "url": "https://www.openssl.org/source/openssl-3.6.5.tar.gz"
     },
     "osquery": {
         "fetchSubmodules": true,
-        "hash": "sha256-UeA3xnaNkOLFmNq4mgZM4f2BX0cidtantaSxgy/ahlk=",
+        "hash": "sha256-x0UrksRVyU78h6g+Bs3l82kQQsjv+AIwHe8GAHmlpSc=",
         "owner": "osquery",
         "repo": "osquery",
-        "rev": "5.23.1"
+        "rev": "5.24.0"
     }
 }
