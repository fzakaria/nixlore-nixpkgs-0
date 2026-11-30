From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux_7_3: 7.3.6 -> 7.3.7
Date: Mon, 30 Nov 2026 13:26:41 +0000
Message-ID: <595562.patch.485401db67e1@nixpkgs.nixlore.dev>
In-Reply-To: <595562@nixpkgs.nixlore.dev>
References: <595562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595562/commits/485401db67e133d8a63419f24dc6ab093e3d40ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f8da3e058dc11d8a93437ff9bef45e4b81c0b7e7)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index ab97a587c685..dbd80115814f 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -35,8 +35,8 @@
         "lts": true
     },
     "7.3": {
-        "version": "7.3.6",
-        "hash": "sha256:08spsh8mx1xvc080y2ihs3gqkx91yh551kfnjbxay3valxsx90w1",
+        "version": "7.3.7",
+        "hash": "sha256:17g561ms26y8q1dxwvnmbp0y0zbvbq5spf90jgj5j3gr286bkjy4",
         "lts": false
     }
 }
