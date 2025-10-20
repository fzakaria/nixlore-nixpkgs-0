From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/54] linux_testing: 6.18-rc1 -> 6.18-rc2
Date: Mon, 20 Oct 2025 06:57:15 +0000
Message-ID: <453748.patch.f1a1bda8d15c@nixpkgs.nixlore.dev>
In-Reply-To: <453748@nixpkgs.nixlore.dev>
References: <453748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453748/commits/f1a1bda8d15cca63e7ecfdbb30f9c661a5d71ef1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index f085cbe780d2..144d74916ee7 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.18-rc1",
-        "hash": "sha256:1warfcvr86as1rcls3g5f9i4az6xqabjwmf6jxlx9dk2l523sl1l",
+        "version": "6.18-rc2",
+        "hash": "sha256:1qnn47hz4q8z1613p4d641qmj71g631zwv7x7nglp9ixg2r4lxzv",
         "lts": false
     },
     "6.1": {
