From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] linux_5_15: 5.15.199 -> 5.15.200
Date: Wed, 11 Feb 2026 13:55:57 +0000
Message-ID: <489418.patch.d1a8a4d75a99@nixpkgs.nixlore.dev>
In-Reply-To: <489418@nixpkgs.nixlore.dev>
References: <489418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489418/commits/d1a8a4d75a9949e301b2a89a8e8ef247d78d6cbc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c68657939dfb23b436e5f67bf435812e38467f65)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index e6e3b4dcb701..ffb9d35a7fbc 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -10,8 +10,8 @@
         "lts": true
     },
     "5.15": {
-        "version": "5.15.199",
-        "hash": "sha256:0bmx5y10mbn05qv0cvh7w6zhgzar88vj2kdm3j4m32hk9jpd7h01",
+        "version": "5.15.200",
+        "hash": "sha256:16193h91mc51p68gsjs6afaai47krf05hxcgp8r0k248cv4b3r7w",
         "lts": true
     },
     "5.10": {
