From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux_6_12: 6.12.87 -> 6.12.88
Date: Thu, 14 May 2026 15:41:09 +0000
Message-ID: <520128.patch.10808cdafe24@nixpkgs.nixlore.dev>
In-Reply-To: <520128@nixpkgs.nixlore.dev>
References: <520128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520128/commits/10808cdafe24e641835a74af07c31729c8510f27
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd350ecf66bb439a80f7dbdf10c9a7f3d9ad1704)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index c146ea3be436..401229afad54 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -25,8 +25,8 @@
         "lts": true
     },
     "6.12": {
-        "version": "6.12.87",
-        "hash": "sha256:0c4qidff0qs2x0mvba83cw3ksaz2af3xwabvc839xvsc9djaf4nc",
+        "version": "6.12.88",
+        "hash": "sha256:1s2x66j46gxw17j8hh5iws0l00aivmphp3mn8vgwbn8sj44gacjb",
         "lts": true
     },
     "6.18": {
