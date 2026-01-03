From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] linux_6_12: 6.12.61 -> 6.12.62
Date: Sat, 03 Jan 2026 20:22:37 +0000
Message-ID: <476689.patch.2b053443b2b5@nixpkgs.nixlore.dev>
In-Reply-To: <476689@nixpkgs.nixlore.dev>
References: <476689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476689/commits/2b053443b2b58d59f03046990d3a4b361e97c637
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 158c7a9c22cabfc57690d6606d400a12ef37442f)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 3b2704dee207..8dd6fe4bbebb 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -30,8 +30,8 @@
         "lts": true
     },
     "6.12": {
-        "version": "6.12.61",
-        "hash": "sha256:0d8pbx0j5g2ag4im5k3dcqiwp5jxjja29p195zqpd1jj0m8p8s8s",
+        "version": "6.12.62",
+        "hash": "sha256:04rcnr7bgrqqfj62l31mxx553bjdalr5f46xjbcmvawgmj2wdqhk",
         "lts": true
     },
     "6.17": {
