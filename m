From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] linux_6_18: 6.18.1 -> 6.18.2
Date: Thu, 18 Dec 2025 15:18:10 +0000
Message-ID: <472072.patch.f9b0e8e7d6f5@nixpkgs.nixlore.dev>
In-Reply-To: <472072@nixpkgs.nixlore.dev>
References: <472072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472072/commits/f9b0e8e7d6f5f811672de116823cbad3a0c4dff3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 402ad0fff048992ac002f3857d9350e1399b781a)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index b657ca25be6f..d0f7b5adfc17 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -35,8 +35,8 @@
         "lts": false
     },
     "6.18": {
-        "version": "6.18.1",
-        "hash": "sha256:1m955svk1sfmhpw5wpkhg1dpnxmwsnpdqnivmw8alaniy3rqp9yh",
+        "version": "6.18.2",
+        "hash": "sha256:0smrmbnlhfivw2kx689wd52aff80gf0gw9wqz4s2nja9nyx6p32m",
         "lts": false
     }
 }
