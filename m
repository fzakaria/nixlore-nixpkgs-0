From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] linux_6_6: 6.6.102 -> 6.6.103
Date: Thu, 28 Aug 2025 15:54:26 +0000
Message-ID: <437957.patch.6ace103b13da@nixpkgs.nixlore.dev>
In-Reply-To: <437957@nixpkgs.nixlore.dev>
References: <437957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437957/commits/6ace103b13dad25090e47dfbd69176a218ca58c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7df9103278c0c1cfcf5edb5473fc4b132c5d2db0)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index a538c73fafdf..783501d9b216 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -25,8 +25,8 @@
         "lts": true
     },
     "6.6": {
-        "version": "6.6.102",
-        "hash": "sha256:0p6yjifwyrqlppn40isgxb0b5vqmljggmnp7w75vlc2c6fvzxll0",
+        "version": "6.6.103",
+        "hash": "sha256:13mi8blsw0gps586qbvh7ga5r9pv9jld4fkbp9vaaaz6qcwdv26j",
         "lts": true
     },
     "6.12": {
