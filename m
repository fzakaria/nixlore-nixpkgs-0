From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] linux_5_15: 5.15.223 -> 5.15.224
Date: Fri, 30 Oct 2026 13:12:47 +0000
Message-ID: <580978.patch.fd0d8b44832c@nixpkgs.nixlore.dev>
In-Reply-To: <580978@nixpkgs.nixlore.dev>
References: <580978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580978/commits/fd0d8b44832cda7d08fad0f9edc1511ef93aac38
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: removed on unstable
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 0f77f6549f0f..d1462fc06cda 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -10,8 +10,8 @@
         "lts": true
     },
     "5.15": {
-        "version": "5.15.223",
-        "hash": "sha256:08vc2mzzprf1v7vcns5kqa8yi68dnzyk2qdrbxcazi1fcn4vmyn1",
+        "version": "5.15.224",
+        "hash": "sha256:0487ncrrs1fsc8mw665vsms7nihssfsrc25bxfcp9xww16nzhmr7",
         "lts": true
     },
     "5.10": {
