From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/47] linux_testing: 6.18-rc2 -> 6.18-rc3
Date: Wed, 29 Oct 2025 14:30:44 +0000
Message-ID: <456736.patch.394c3b39ef2d@nixpkgs.nixlore.dev>
In-Reply-To: <456736@nixpkgs.nixlore.dev>
References: <456736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456736/commits/394c3b39ef2dd9a8afe1f90bef32a0456255fa01
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index eddd064fa50b..ce9a414214a5 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.18-rc2",
-        "hash": "sha256:1qnn47hz4q8z1613p4d641qmj71g631zwv7x7nglp9ixg2r4lxzv",
+        "version": "6.18-rc3",
+        "hash": "sha256:01cjjg23av5p8hxbqwfz4jbl0rzm3d1ldibapqcbkkxfcjri612n",
         "lts": false
     },
     "6.1": {
