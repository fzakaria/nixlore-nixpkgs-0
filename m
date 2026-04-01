From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] linux_6_19: 6.19.9 -> 6.19.10
Date: Wed, 01 Apr 2026 06:04:09 +0000
Message-ID: <505563.patch.0a9d536e5ca2@nixpkgs.nixlore.dev>
In-Reply-To: <505563@nixpkgs.nixlore.dev>
References: <505563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505563/commits/0a9d536e5ca2255bcdd775962f4ab4f8c21bd2e1
X-GitHub-Login: jdorel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba36626f0c69d054191bcf79acdc78360bca6f66)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index c9737c389c8b..ef9d7bda0956 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -35,8 +35,8 @@
         "lts": true
     },
     "6.19": {
-        "version": "6.19.9",
-        "hash": "sha256:1gsmklhqpx5k9wca3gr8j439q8khr9byy7ivxqyr9qqjmyinhq61",
+        "version": "6.19.10",
+        "hash": "sha256:072s76238rnf87yhdy15nbxfyq7x3ch7p2v14dq4pq551qd48va6",
         "lts": false
     }
 }
