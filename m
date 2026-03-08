From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/36] linux_testing: 6.19-rc8 -> 7.0-rc2
Date: Sun, 08 Mar 2026 09:51:13 +0000
Message-ID: <497850.patch.2262713c9b90@nixpkgs.nixlore.dev>
In-Reply-To: <497850@nixpkgs.nixlore.dev>
References: <497850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497850/commits/2262713c9b90985749490f6e7c8eea5fcd11ccc9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 51c85bacf3f6..bfbc16d95176 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.19-rc8",
-        "hash": "sha256:1vwlhsk3cry48p9v2kqqxkmrsw2sjgspfylv3c7r5430yk7fhyg1",
+        "version": "7.0-rc2",
+        "hash": "sha256:11zw5rck5hg1w8jjjgc8hjmswzdv4k1wqnkg4zmzxg0ds447cd0b",
         "lts": false
     },
     "6.1": {
