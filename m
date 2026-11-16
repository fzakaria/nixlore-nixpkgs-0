From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 7.4-rc2 -> 7.4-rc3
Date: Mon, 16 Nov 2026 21:33:40 +0000
Message-ID: <589188.patch.b39c8601197b@nixpkgs.nixlore.dev>
In-Reply-To: <589188@nixpkgs.nixlore.dev>
References: <589188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589188/commits/b39c8601197b25a75aa78f60cafb1d326dfff1b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 00aad0872e52b1690aeabc9eb2466d1eb70bc94c)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 8310f7aa499a..473f83998ab4 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "7.4-rc2",
-        "hash": "sha256:1c52d9h7603pb3p7613zzv8m93crn4yvdgrhyy6lffcyw38hzpdg",
+        "version": "7.4-rc3",
+        "hash": "sha256:0pq3lkn512bdyb56nicd1cb688lv016bmxlalk2819ki9qjwjga6",
         "lts": false
     },
     "6.1": {
