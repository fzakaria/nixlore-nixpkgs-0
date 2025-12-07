From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] linux_6_17: 6.17.10 -> 6.17.11
Date: Sun, 07 Dec 2025 02:39:04 +0000
Message-ID: <468591.patch.af5872e07648@nixpkgs.nixlore.dev>
In-Reply-To: <468591@nixpkgs.nixlore.dev>
References: <468591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468591/commits/af5872e07648e03194e1a207cceaf2f04083ef77
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e13badd89f8289457a61d4bc5c289c8038570f2a)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index cdc4d5f286e3..145b1e55a75e 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -35,8 +35,8 @@
         "lts": true
     },
     "6.17": {
-        "version": "6.17.10",
-        "hash": "sha256:1kf8slgkvv9x6i1111l78p93y65rscdxarh05spx1njh797k8zzs",
+        "version": "6.17.11",
+        "hash": "sha256:0zi5mw6953iic9hwx78bjww81mcpb9y2sj5dgf819w9506pihjwk",
         "lts": false
     },
     "6.18": {
