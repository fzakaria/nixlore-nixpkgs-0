From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] linux_6_18: 6.18.65 -> 6.18.66
Date: Mon, 30 Nov 2026 12:37:28 +0000
Message-ID: <595543.patch.34fe310a0af6@nixpkgs.nixlore.dev>
In-Reply-To: <595543@nixpkgs.nixlore.dev>
References: <595543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595543/commits/34fe310a0af67d166e7c4f0ed8881a968f73a6f7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b08aac173cd8411506bceac8fb906a73dcc81d6)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index dbd80115814f..47c65890d758 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -30,8 +30,8 @@
         "lts": true
     },
     "6.18": {
-        "version": "6.18.65",
-        "hash": "sha256:07c0jpy8rb6iz2bxwiqnv9xf5z33czlgjahfb85wb7ghavwhc9n9",
+        "version": "6.18.66",
+        "hash": "sha256:1a8i328l9yv6gdawz23avdp47cshsrlshfp9d9jw0mmbrjmv887c",
         "lts": true
     },
     "7.3": {
