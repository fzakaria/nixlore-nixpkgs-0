From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _1password-gui: 8.12.46 -> 8.12.48 (darwin only)
Date: Fri, 04 Dec 2026 18:44:59 +0000
Message-ID: <597604.patch.46375bf8bea3@nixpkgs.nixlore.dev>
In-Reply-To: <597604@nixpkgs.nixlore.dev>
References: <597604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597604/commits/46375bf8bea3dca8eb0e921120ade11d5166461f
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-gui/sources.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/sources.json b/pkgs/by-name/_1/_1password-gui/sources.json
index 4a01a30e7333..26d774d656d4 100644
--- a/pkgs/by-name/_1/_1password-gui/sources.json
+++ b/pkgs/by-name/_1/_1password-gui/sources.json
@@ -14,15 +14,15 @@
       }
     },
     "darwin": {
-      "version": "8.12.46",
+      "version": "8.12.48",
       "sources": {
         "x86_64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.12.46-x86_64.zip",
-          "hash": "sha256-heuFNLJowSlovBrr50f+hqug7gfirB1ZEWbWTsZt10U="
+          "url": "https://downloads.1password.com/mac/1Password-8.12.48-x86_64.zip",
+          "hash": "sha256-fyCyrArprTdAc1PL39OGKrS9euM/GrZPraqwKv6EH9w="
         },
         "aarch64": {
-          "url": "https://downloads.1password.com/mac/1Password-8.12.46-aarch64.zip",
-          "hash": "sha256-f0TuyualJAl0i6Xta5TWs4OUn2KOLMzT0eR5j6MEYfw="
+          "url": "https://downloads.1password.com/mac/1Password-8.12.48-aarch64.zip",
+          "hash": "sha256-x8X1aaBIc9MrdB2C0BAWTu9eONDJLiC1ON3DLJbcStI="
         }
       }
     }
