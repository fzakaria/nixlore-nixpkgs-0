From: "Jack Boykin" <jtboykin.jb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_testing: 7.2-rc7 -> 7.3-rc1
Date: Mon, 07 Sep 2026 00:37:01 +0000
Message-ID: <560730.patch.8ef7b67bf17e@nixpkgs.nixlore.dev>
In-Reply-To: <560730@nixpkgs.nixlore.dev>
References: <560730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560730/commits/8ef7b67bf17e76661f1506b7e2586706ae59b8cd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 08884974d8d4ed39a18bfd72c1f81ba0f692dac4)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 30da775bd7ba..84c349595f0a 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "7.2-rc7",
-        "hash": "sha256:1qr0k903z5v5w9zm5xsmmzcgxmxgx9vwz32g6zhs14s4sn5s0dgw",
+        "version": "7.3-rc1",
+        "hash": "sha256:1wwg9m0fg3pibm3fvsf6jc31c4xd5wpisxpr0ycxn2sfizql94ff",
         "lts": false
     },
     "6.1": {
