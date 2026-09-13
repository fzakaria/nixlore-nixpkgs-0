From: "Jack Boykin" <jtboykin.jb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_testing: 7.3-rc2 -> 7.3-rc3
Date: Sun, 13 Sep 2026 23:59:05 +0000
Message-ID: <563046.patch.792ff925cf10@nixpkgs.nixlore.dev>
In-Reply-To: <563046@nixpkgs.nixlore.dev>
References: <563046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563046/commits/792ff925cf10f898a1fa889afdda1fac179ef7c9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e19bac49e918b10ada6abcec45d09558735c520e)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 982ebfb1e54a..5e27f13231c7 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "7.3-rc2",
-        "hash": "sha256:1ysspc93ggydcic9dsg6ibkr1xcfakqjfp9xymma9pwq6wybpwnb",
+        "version": "7.3-rc3",
+        "hash": "sha256:0zrdl82lfs3jxbx9gfi9klaq5078r18277bhikxyibx0mq78ykax",
         "lts": false
     },
     "6.1": {
