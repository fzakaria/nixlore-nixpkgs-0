From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 7.4-rc5 -> 7.4-rc6
Date: Sun, 06 Dec 2026 23:46:33 +0000
Message-ID: <598509.patch.dd2c0b131193@nixpkgs.nixlore.dev>
In-Reply-To: <598509@nixpkgs.nixlore.dev>
References: <598509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598509/commits/dd2c0b1311933ab6001e4c37de0e8b757a944789
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 8e9d1c60271d..b5987b426d94 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "7.4-rc5",
-        "hash": "sha256:0fdr9q6dgclkv6m60cnm6ili62pv2l5lfzjbbmvl73pgbshb0py9",
+        "version": "7.4-rc6",
+        "hash": "sha256:15ncv8l33yhgjasy2z9fmfii03g89xq8hm5q35p39118zzqj8k5c",
         "lts": false
     },
     "6.1": {
