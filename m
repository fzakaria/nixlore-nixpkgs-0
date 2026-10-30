From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] linux_5_10: 5.10.272 -> 5.10.273
Date: Fri, 30 Oct 2026 13:12:48 +0000
Message-ID: <580978.patch.f3299d28bb9e@nixpkgs.nixlore.dev>
In-Reply-To: <580978@nixpkgs.nixlore.dev>
References: <580978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580978/commits/f3299d28bb9e945b10c4355405a29f78c96b9c95
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: removed on unstable
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index d1462fc06cda..5c59d61acb7f 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -15,8 +15,8 @@
         "lts": true
     },
     "5.10": {
-        "version": "5.10.272",
-        "hash": "sha256:050n6mq4mk65nm85zwwk6m32q12rw1xv62yi7qigl2f01zdygrp7",
+        "version": "5.10.273",
+        "hash": "sha256:17cp6935n8f6cc38hch92b4lisg60k6fi96pkyk7y8pnlb6jpv02",
         "lts": true
     },
     "6.6": {
