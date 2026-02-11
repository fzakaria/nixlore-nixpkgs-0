From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] linux_6_6: 6.6.123 -> 6.6.124
Date: Wed, 11 Feb 2026 13:55:55 +0000
Message-ID: <489418.patch.fd5f85f41974@nixpkgs.nixlore.dev>
In-Reply-To: <489418@nixpkgs.nixlore.dev>
References: <489418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489418/commits/fd5f85f41974714ddf2ab5a9bf27510686a4ed99
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4db8004da5558bddc87518498c62f2ccfe6a0c5b)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index bd1c18b6d427..a14c9d9b01c5 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -20,8 +20,8 @@
         "lts": true
     },
     "6.6": {
-        "version": "6.6.123",
-        "hash": "sha256:1ca5x6ri5i8xcm4dc5hv6b0xyv9npb9dy0wfvzi9g44al6sx85m6",
+        "version": "6.6.124",
+        "hash": "sha256:0kkri7y9g5c7hylwsdc2wq2drhniay171nnccr533qlvisgzpbm7",
         "lts": true
     },
     "6.12": {
