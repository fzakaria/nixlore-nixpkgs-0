From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_testing: 6.19-rc8 -> 7.0-rc1
Date: Tue, 24 Feb 2026 15:27:36 +0000
Message-ID: <493688.patch.d0d340c25343@nixpkgs.nixlore.dev>
In-Reply-To: <493688@nixpkgs.nixlore.dev>
References: <493688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493688/commits/d0d340c253430eb870e15a2da0e1b7f5fb9cf034
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 0dd8cc79f635..2748fb46c756 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.19-rc8",
-        "hash": "sha256:1vwlhsk3cry48p9v2kqqxkmrsw2sjgspfylv3c7r5430yk7fhyg1",
+        "version": "7.0-rc1",
+        "hash": "sha256:1q6z6fk3769n63qq2m1bygjam8sh00rhnkdq1cn1nzb6lhzbmp44",
         "lts": false
     },
     "6.1": {
