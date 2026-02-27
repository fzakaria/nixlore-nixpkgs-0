From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/57] linux_6_18: 6.18.13 -> 6.18.14
Date: Fri, 27 Feb 2026 00:20:14 +0000
Message-ID: <494525.patch.5e43c7c880f6@nixpkgs.nixlore.dev>
In-Reply-To: <494525@nixpkgs.nixlore.dev>
References: <494525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494525/commits/5e43c7c880f61df58c4b28f1abcda6350873dca4
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/kernels-org.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 2dccae7ecd97..fad7f3538163 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -30,9 +30,9 @@
         "lts": true
     },
     "6.18": {
-        "version": "6.18.13",
-        "hash": "sha256:0zv8qml075jpk2i58cxp61hm3yb74mpkbkjg15n87riqzmakqb7d",
-        "lts": false
+        "version": "6.18.14",
+        "hash": "sha256:1f3wv9vdg43cy1lnqd60zqgki6px67mdhfkfnpk1npqq5akk86cd",
+        "lts": true
     },
     "6.19": {
         "version": "6.19.4",
