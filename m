From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] linux_6_17: 6.17.11 -> 6.17.12
Date: Sat, 17 Jan 2026 07:11:21 +0000
Message-ID: <480931.patch.d8aa0efd81a3@nixpkgs.nixlore.dev>
In-Reply-To: <480931@nixpkgs.nixlore.dev>
References: <480931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480931/commits/d8aa0efd81a3a98032e8555acc8f5a34b66e2bb1
X-GitHub-Login: RuboGubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24e1ddfeed202cb51396c79824f6c828a3091d84)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index b2e50da706eb..3b2704dee207 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -35,8 +35,8 @@
         "lts": true
     },
     "6.17": {
-        "version": "6.17.11",
-        "hash": "sha256:0zi5mw6953iic9hwx78bjww81mcpb9y2sj5dgf819w9506pihjwk",
+        "version": "6.17.12",
+        "hash": "sha256:1mlqirjzyx3zvvm87gf7slj2d5gdpp13vw91dgbfk54iz6b08y22",
         "lts": false
     },
     "6.18": {
