From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] linux_7_3: 7.3.7 -> 7.3.8
Date: Sun, 06 Dec 2026 05:42:48 +0000
Message-ID: <598211.patch.64a2500680be@nixpkgs.nixlore.dev>
In-Reply-To: <598211@nixpkgs.nixlore.dev>
References: <598211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598211/commits/64a2500680bea722bf52f19870134e121257cb34
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7e195515edea756536cb51032eeb33aa05f54b01)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 4cd5ffa6474d..5a05fb02b0d1 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -25,8 +25,8 @@
         "lts": true
     },
     "7.3": {
-        "version": "7.3.7",
-        "hash": "sha256:17g561ms26y8q1dxwvnmbp0y0zbvbq5spf90jgj5j3gr286bkjy4",
+        "version": "7.3.8",
+        "hash": "sha256:1v1fwbh6496fh6b10q4zi7vlmb3zj32lq54i1yr1p5y9gvriiqcj",
         "lts": false
     }
 }
