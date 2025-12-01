From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linux_6_17: 6.17.9 -> 6.17.10
Date: Mon, 01 Dec 2025 12:14:26 +0000
Message-ID: <466793.patch.5539e7c195bc@nixpkgs.nixlore.dev>
In-Reply-To: <466793@nixpkgs.nixlore.dev>
References: <466793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466793/commits/5539e7c195bcf2dff1d67dd736c8b8ab2981a87f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9947990ab5196292333f3d52ef14eee970c9c3ba)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 0b1d3e3b16d6..2872197a40ac 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -35,8 +35,8 @@
         "lts": true
     },
     "6.17": {
-        "version": "6.17.9",
-        "hash": "sha256:01lfiw67jm853jr3wddvv0hl6lljscg2ils4ips9sl1wjlxq023d",
+        "version": "6.17.10",
+        "hash": "sha256:1kf8slgkvv9x6i1111l78p93y65rscdxarh05spx1njh797k8zzs",
         "lts": false
     },
     "6.18": {
