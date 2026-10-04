From: "Jack Boykin" <jtboykin.jb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 7.3-rc5 -> 7.3-rc6
Date: Sun, 04 Oct 2026 22:40:21 +0000
Message-ID: <570305.patch.40525392c927@nixpkgs.nixlore.dev>
In-Reply-To: <570305@nixpkgs.nixlore.dev>
References: <570305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570305/commits/40525392c927b048edd6ec4f00b17d5e85785de4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ec0364b1900a608fca63b4157f93b43ec5ff3b91)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 365c49400366..66349d469d56 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "7.3-rc5",
-        "hash": "sha256:1slzmxyadz75p6lbk373x1waapyr6ggm6mz999sy5xkmidzg5d1n",
+        "version": "7.3-rc6",
+        "hash": "sha256:0ry76lwn873ks2a547ba95ydmx566n2dql0ij6k0y9vb7dkhcpfz",
         "lts": false
     },
     "6.1": {
