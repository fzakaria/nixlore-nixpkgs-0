From: "SumitKumar-17" <sumitkumar@kgpian.iitkgp.ac.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lvm2: 2.03.34 -> 2.03.35(NixOS#444858)
Date: Sat, 27 Sep 2025 15:40:17 +0000
Message-ID: <446682.patch.fa7f173355d7@nixpkgs.nixlore.dev>
In-Reply-To: <446682@nixpkgs.nixlore.dev>
References: <446682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446682/commits/fa7f173355d7726ab50ef702af254da0514c00e7
X-GitHub-Login: SumitKumar-17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/2_03.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/2_03.nix b/pkgs/os-specific/linux/lvm2/2_03.nix
index 774f3df953da..e4722b5f83b7 100644
--- a/pkgs/os-specific/linux/lvm2/2_03.nix
+++ b/pkgs/os-specific/linux/lvm2/2_03.nix
@@ -1,4 +1,4 @@
 import ./common.nix {
-  version = "2.03.33";
-  hash = "sha256-vkur2KmG1zJ58edfux0zy0FVm3XCBjYReBv+uMLe8Tk=";
+  version = "2.03.35";
+  hash = "sha256-ebf28b3427535e2b5abd9991cd839b61622a0dbfb8c86df0f7af1f69dcaa8371";
 }
